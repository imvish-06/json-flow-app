document.getElementById("fileInput").addEventListener("change", function (e) {
  const file = e.target.files[0];
  if (!file) return;

  const reader = new FileReader();
  reader.onload = () => {
    const json = JSON.parse(reader.result);
    render(json);
  };
  reader.readAsText(file);
});

function render(data) {
  const svg = d3.select("#diagram");
  svg.selectAll("*").remove();

  const width = svg.node().clientWidth || 900;
  const height = svg.node().clientHeight || 600;

  const container = svg.append("g");

  svg.call(
    d3.zoom()
      .scaleExtent([0.4, 2.5])
      .on("zoom", (event) => {
        container.attr("transform", event.transform);
      })
  );

  let nodes = [];
  let links = [];
  let id = 0;

  function walk(obj, name, parentId = null, parentName = "ROOT") {
    const currentId = id++;

    const isObject = typeof obj === "object" && obj !== null;

    nodes.push({
      id: currentId,
      label: name,
      parent: parentName,
      value: null,
      type: isObject ? "Table/Object" : "Field"
    });

    if (parentId !== null) {
      links.push({ source: parentId, target: currentId });
    }

    if (isObject) {
      if (Array.isArray(obj)) {
        obj.forEach(item => {
          walk(item, name, parentId, parentName);
        });
      } else {
        for (let key in obj) {
          const val = obj[key];
          if (typeof val === "object" && val !== null) {
            walk(val, key, currentId, name);
          } else {
            nodes.push({
              id: id,
              label: key,
              parent: name,
              value: val,
              type: "Field"
            });
            links.push({ source: currentId, target: id });
            id++;
          }
        }
      }
    }
  }

  walk(data, "ROOT");

  const simulation = d3.forceSimulation(nodes)
    .force("link", d3.forceLink(links).id(d => d.id).distance(130))
    .force("charge", d3.forceManyBody().strength(-380))
    .force("center", d3.forceCenter(width / 2, height / 2));

  const link = container.selectAll("line")
    .data(links)
    .enter()
    .append("line")
    .attr("stroke", "#bdbdbd");

  const node = container.selectAll(".node")
    .data(nodes)
    .enter()
    .append("g")
    .attr("class", "node")
    .on("click", (event, d) => {
      event.stopPropagation();
      document.getElementById("infoBox").innerHTML = `
        <strong>Name:</strong> ${d.label}<br>
        <strong>Type:</strong> ${d.type}<br>
        <strong>Value:</strong> ${d.value ?? "—"}<br>
        <strong>Parent:</strong> ${d.parent}
      `;
    })
    .call(
      d3.drag()
        .on("start", dragstarted)
        .on("drag", dragged)
        .on("end", dragended)
    );

  node.append("circle")
    .attr("r", d => d.type === "Table/Object" ? 28 : 22)
    .attr("fill", d => d.type === "Table/Object" ? "#1e3a8a" : "#3b82f6");

  node.append("text")
    .text(d => d.label.length > 12 ? d.label.slice(0, 12) + "…" : d.label)
    .attr("text-anchor", "middle")
    .attr("dominant-baseline", "middle")
    .attr("fill", "white")
    .attr("font-size", "10px")
    .style("pointer-events", "none");

  node.append("title")
    .text(d =>
      `Name: ${d.label}\nType: ${d.type}\nParent: ${d.parent}\nValue: ${d.value ?? "—"}`
    );

  simulation.on("tick", () => {
    link
      .attr("x1", d => d.source.x)
      .attr("y1", d => d.source.y)
      .attr("x2", d => d.target.x)
      .attr("y2", d => d.target.y);

    node.attr("transform", d => `translate(${d.x}, ${d.y})`);
  });

  function dragstarted(event, d) {
    if (!event.active) simulation.alphaTarget(0.3).restart();
    d.fx = d.x;
    d.fy = d.y;
  }

  function dragged(event, d) {
    d.fx = event.x;
    d.fy = event.y;
  }

  function dragended(event, d) {
    if (!event.active) simulation.alphaTarget(0);
    d.fx = null;
    d.fy = null;
  }
}
