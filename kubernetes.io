<mxGraphModel dx="1422" dy="792" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1100" pageHeight="850" math="0" shadow="0">
  <root>
    <mxCell id="0" />
    <mxCell id="1" parent="0" />
    
    <!-- YOUR COMPUTER (INSTRUCTIONS VIA KUBECTL) -->
    <mxCell id="user_pc" value="&lt;b&gt;Your Computer&lt;/b&gt;&lt;br&gt;Runs: kubectl&lt;br&gt;(Sends Deploy Instructions)" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;" vertex="1" parent="1">
      <mxGeometry x="40" y="80" width="180" height="80" as="geometry" />
    </mxCell>

    <!-- INTERNET / EXTERNAL TRAFFIC -->
    <mxCell id="internet" value="&lt;b&gt;The Internet&lt;/b&gt;&lt;br&gt;Generates HTTP Message&lt;br&gt;(User Traffic)" style="ellipse;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;" vertex="1" parent="1">
      <mxGeometry x="40" y="240" width="180" height="80" as="geometry" />
    </mxCell>

    <!-- KUBERNETES CLUSTER BOUNDARY -->
    <mxCell id="k8s_cluster" value="&lt;b&gt;Kubernetes Cluster Boundary&lt;/b&gt;" style="swimlane;whiteSpace=wrap;html=1;fillColor=#f5f5f5;fontColor=#333333;strokeColor=#666666;startSize=40;dashed=1;" vertex="1" parent="1">
      <mxGeometry x="300" y="40" width="760" height="560" as="geometry" />
    </mxCell>

    <!-- HOST MACHINE 1: MASTER CONTROL PLANE -->
    <mxCell id="host_1" value="&lt;b&gt;Host Machine 1: Control Plane Node&lt;/b&gt;&lt;br&gt;(Master Node)" style="swimlane;whiteSpace=wrap;html=1;fillColor=#e1d5e7;strokeColor=#9673a6;startSize=30;" vertex="1" parent="k8s_cluster">
      <mxGeometry x="30" y="60" width="200" height="240" as="geometry" />
    </mxCell>
    <mxCell id="api_server" value="&lt;b&gt;kube-apiserver&lt;/b&gt;&lt;br&gt;Validates &amp; Configures Cluster" style="rounded=0;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#9673a6;" vertex="1" parent="host_1">
      <mxGeometry x="20" y="50" width="160" height="60" as="geometry" />
    </mxCell>
    <mxCell id="etcd" value="&lt;b&gt;etcd&lt;/b&gt;&lt;br&gt;Cluster State Storage" style="shape=cylinder3;whiteSpace=wrap;html=1;boundedLbl=1;backgroundOutline=1;size=15;fillColor=#ffffff;strokeColor=#9673a6;" vertex="1" parent="host_1">
      <mxGeometry x="50" y="140" width="100" height="80" as="geometry" />
    </mxCell>

    <!-- HOST MACHINE 2: WORKER NODE A -->
    <mxCell id="host_2" value="&lt;b&gt;Host Machine 2: Worker Node A&lt;/b&gt;" style="swimlane;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;startSize=30;" vertex="1" parent="k8s_cluster">
      <mxGeometry x="260" y="60" width="470" height="210" as="geometry" />
    </mxCell>
    <mxCell id="service_blog" value="&lt;b&gt;Service: Blog-SVC&lt;/b&gt;&lt;br&gt;(Routes HTTP Traffic)" style="rounded=0;whiteSpace=wrap;html=1;fillColor=#f8cecc;strokeColor=#b85450;" vertex="1" parent="host_2">
      <mxGeometry x="20" y="75" width="130" height="60" as="geometry" />
    </mxCell>
    <mxCell id="pod_blog" value="&lt;b&gt;Pod: Blog Web Application&lt;/b&gt;" style="swimlane;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;startSize=25;" vertex="1" parent="host_2">
      <mxGeometry x="180" y="45" width="270" height="140" as="geometry" />
    </mxCell>
    <mxCell id="container_blog" value="&lt;b&gt;Container&lt;/b&gt;&lt;br&gt;(Node.js Engine / HTML)" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#d6b656;" vertex="1" parent="pod_blog">
      <mxGeometry x="20" y="45" width="110" height="65" as="geometry" />
    </mxCell>
    <mxCell id="volume_blog" value="&lt;b&gt;Volume&lt;/b&gt;&lt;br&gt;(Local Storage)" style="shape=cylinder3;whiteSpace=wrap;html=1;boundedLbl=1;backgroundOutline=1;size=10;fillColor=#ffffff;strokeColor=#d6b656;" vertex="1" parent="pod_blog">
      <mxGeometry x="160" y="45" width="90" height="65" as="geometry" />
    </mxCell>

    <!-- HOST MACHINE 3: WORKER NODE B -->
    <mxCell id="host_3" value="&lt;b&gt;Host Machine 3: Worker Node B&lt;/b&gt;" style="swimlane;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;startSize=30;" vertex="1" parent="k8s_cluster">
      <mxGeometry x="260" y="290" width="470" height="240" as="geometry" />
    </mxCell>
    <mxCell id="service_game" value="&lt;b&gt;Service: Game-SVC&lt;/b&gt;&lt;br&gt;(Exposes Port 7777)" style="rounded=0;whiteSpace=wrap;html=1;fillColor=#f8cecc;strokeColor=#b85450;" vertex="1" parent="host_3">
      <mxGeometry x="20" y="90" width="130" height="60" as="geometry" />
    </mxCell>
    <mxCell id="pod_game" value="&lt;b&gt;Pod: Video Game Server&lt;/b&gt;" style="swimlane;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;startSize=25;" vertex="1" parent="host_3">
      <mxGeometry x="180" y="55" width="270" height="140" as="geometry" />
    </mxCell>
    <mxCell id="container_game" value="&lt;b&gt;Container&lt;/b&gt;&lt;br&gt;(Game Binary Engine)" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#d6b656;" vertex="1" parent="pod_game">
      <mxGeometry x="20" y="45" width="110" height="65" as="geometry" />
    </mxCell>
    <mxCell id="volume_game" value="&lt;b&gt;Volume&lt;/b&gt;&lt;br&gt;(Player Save States)" style="shape=cylinder3;whiteSpace=wrap;html=1;boundedLbl=1;backgroundOutline=1;size=10;fillColor=#ffffff;strokeColor=#d6b656;" vertex="1" parent="pod_game">
      <mxGeometry x="160" y="45" width="90" height="65" as="geometry" />
    </mxCell>

    <!-- EXTERNAL DATABASE MACHINE (OUTSIDE CLUSTER) -->
    <mxCell id="ext_db" value="&lt;b&gt;External Machine / API&lt;/b&gt;&lt;br&gt;Managed PostgreSQL Cloud DB&lt;br&gt;(Not part of K8s cluster)" style="shape=database;whiteSpace=wrap;html=1;fillColor=#e3c800;fontColor=#000000;strokeColor=#B09500;" vertex="1" parent="1">
      <mxGeometry x="840" y="650" width="180" height="100" as="geometry" />
    </mxCell>

    <!-- NETWORKING CONNECTIONS / ARROWS -->
    <!-- Kubectl Instructions -->
    <mxCell id="edge_kubectl" value="kubectl apply -f deployment.yaml" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;strokeWidth=2;strokeColor=#0000FF;" edge="1" parent="1" source="user_pc" target="api_server">
      <mxGeometry relative="1" as="geometry" />
    </mxCell>
    
    <!-- HTTP Message Flow -->
    <mxCell id="edge_http" value="HTTP Message (GET /index.html)" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;strokeWidth=2;strokeColor=#FF0000;" edge="1" parent="1" source="internet" target="service_blog">
      <mxGeometry relative="1" as="geometry">
        <Array points="points">
          <mxPoint x="240" y="280" />
          <mxPoint x="240" y="165" />
        </Array>
      </mxGeometry>
    </mxCell>
    
    <!-- Service to Pod Routing (Blog) -->
    <mxCell id="edge_svc_blog" value="Routes Traffic" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;strokeWidth=1;strokeColor=#FF0000;" edge="1" parent="1" source="service_blog" target="container_blog">
      <mxGeometry relative="1" as="geometry" />
    </mxCell>

    <!-- Pod to External DB connection -->
    <mxCell id="edge_db" value="Persists Data via SQL" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;strokeWidth=1;dashed=1;strokeColor=#7F00FF;" edge="1" parent="1" source="volume_blog" target="ext_db">
      <mxGeometry relative="1" as="geometry">
        <Array points="points">
          <mxPoint x="745" y="620" />
          <mxPoint x="930" y="620" />
        </Array>
      </mxGeometry>
    </mxCell>

  </root>
</mxGraphModel>
