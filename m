Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F46606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 21:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JpkTlM7a
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AAA6C80DE6;
	Mon,  7 Dec 2026 21:23:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ruLwp850iiLT; Mon,  7 Dec 2026 21:23:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A3D5480DEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796678613;
	b=Iug7Os/38XDM191soyzX8gd78S+ypt5RKbE03wEE4iwY7q4TGFWYGteClxxGwSYoxXh1
	 pHfczuDCdQx12ClIDx9K2E9L5Ch/7RWbaqmBZMF/FkJKzY/d6yt2Zs5owYjpNdhDrl0Ma
	 878p4rdlnYdymmZM4+FuhiST6mONZV1Xm8k34YHp54kRod9L5qPK3SxBmrrO/HSbcKv7T
	 ynLF/epMIxhtJ8un9Mzpc3VWT5k9B/nQoIuftYasb5rqJ06hA2r7oZUmefsYyhNFgZJVe
	 Z5CKj/e6Q4ARZbjGg4X5QHxWLNGADZVfD+kDVT0rdHfOAXok8pDYs7YFb8qkbXLzTDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796678613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Received:Received:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=iAK29WTDIo8ygpSMIQZFi9i3sARQexvmLx770agUzu0=;
	b=nkIjOoPNXhUtzVWt0K0av+KSRVIYNEGqLas6CoQGva8xDVm0WPb6LBsEo0tenby2305d
	 tmQ50IM9pHx4MQuow0+thrKldKxb0Dxco0PPGwfKcuCUudnDIDRkcw4oJE+Ouf3OYb5pa
	 E78jX/QNl/obqmduWsjvdAF5hSRZhFMRPS8Zxb925oDFEh17sfQDNU7eB1+QgqSP6EFjH
	 9RmA8OdGa5tT3XflEIggcVArGwU7yT2T9ReWnQQRbvUBefHLLx9n7j50Rloc/ONCxJ+OU
	 1N8EIpzIlsXKwchxPiOBFDAJYx6EfO40llBiCerkLLlQL/u6OtPkBzX6f+jyWC9jyng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796678613;
	bh=iAK29WTDIo8ygpSMIQZFi9i3sARQexvmLx770agUzu0=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=JpkTlM7aBiCJwghKhPA9t3SfvhvZtfHE4LD4vqNjbsPhwaQu62x9Hj6ZDO1x48Brx
	 zqKyOoGNerTlxsZZfye9T3u5kqTjkbVq9UVPA3MnOA/0A7BQ/AQSQw7WevF0IbjYj4
	 QO+8JlgxGgvQ2z0snkod4QTutbQbzUP1KTdDFsmXq9dJ81lFh3/nYSx4W5xn1HT8PM
	 QhxnybSSwa7LFTOo+ajkO276vRpbw/bJtadPcPLcWyhbwIfPDdPd7HJmy9DyMo7CkY
	 ftvmlqPOs4UiVpW4VxZUU7jBQMFalTY8oMj6Kq01n1+6/mIaWqE87mJ4Q58DSbKTSj
	 qhuQY05OD+bsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A3D5480DEA;
	Mon,  7 Dec 2026 21:23:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E20D372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5B265405A6
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T_j4HI16xtjo for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 21:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B1D54054B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c112::7;
 helo=cy3pr05cu001.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c112::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1B1D54054B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:29 +0000 (UTC)
Received: from MN0PR03CA0014.namprd03.prod.outlook.com (2603:10b6:208:52f::30)
 by SN7PR12MB8818.namprd12.prod.outlook.com (2603:10b6:806:34b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:23:23 +0000
Received: from IA0PEPF00000046.namprd04.prod.outlook.com
 (2603:10b6:208:52f:cafe::aa) by MN0PR03CA0014.outlook.office365.com
 (2603:10b6:208:52f::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 21:23:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 IA0PEPF00000046.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 21:23:22 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:23:22 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:23:21 -0600
Received: from xirengwts09.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 15:23:20 -0600
To: <buildroot@buildroot.org>
Date: Mon, 7 Dec 2026 21:23:14 +0000
Message-ID: <20261207212316.965032-1-neal.frager@amd.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000046:EE_|SN7PR12MB8818:EE_
X-MS-Office365-Filtering-Correlation-Id: 392121d8-5804-46a7-33c2-08df54a8528a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|13003099007|18002099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261022115727099003|261022075727099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 2xpRnVnmlnm9wVoZtLfozwiT3DdGSNJZ7CK9Ln5zdsccBdEc4PRd9L5Ve4BHKHTNsV36gduVXgeeybJ2AOGZzDI4cb7oyv135mWhc2RPaCGqJSDWODdZjJfmiOeYzLbaZd1aRFSyU4WGPGcWiOcDQMg6dTj0OuEsyR9lryD856pQVwHu/g7VhLQDxkDIfiTn2+LodFPZo31R3q+hWqW0ZQN73RUD2wE144YxKN1a8+gj3rYHydWiYbdyzXhZXrUHEl5uSXMSWfxhWbiMl65qQi8mhRWsa8pRSi776U/iblAxnj5g5VVyuZ039gdP9Af5frxujckRM9JZwDH0x3el+fqTTu7JzRfb0kFwoxuBnItCyC4Q37rV3AY+zPjG9Q2JaBTtBH1iZHniTCXaqaMcEC8QoLFhB50bdANtdQMdPUqAw8kSLurHA00ZaY/ooSjZ1sg+d1uZZZdrLhrKQSL3raZmGS6mlo6ZnSKsE0wXzhIEB4B0CuVIwBpImz+uZAXdjWH5cIxxZQ+N+Eb+Smp8e9/Uzv/7nefK/vGhH//w21Rl8vYcJF7vyDz/y2xiDmVC3BonBPaOhLMjl9uTNW/Pxm/ag1702xImQkgLi/pWrb14k1dxwE7hx1soS/G3+Aq2Cr6twzrHSHe2BqKYOCe0kkik4Ky9KiUkzzS7yqEtaLYykWzAlBC6lPrZII21H/hxxJrmkT4KyabFOMrGGvwKbixWuKcDlGmDNHGk0z71cAkaVkI5TkO+Aebat7YknG4eLPohaecHSWyLozWr2PTizw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(13003099007)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261022115727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FiiWLoL97maeicRGxODLsHb6BzYwH/EiBJ8Ar1i+p3QbPkahoyBRhqPG5LQ08A6+GT67UgQhXha5/Og8a0bieTNQhLjh1MWiD1tROXcsWne/CLeklaME2nz12ukkEUu19dmkldj+aENrqEMgjstNmxbT+y9LPGuK/+8/7bzisQJ62oLHNm6ozx/C2k/owosIEdc5mD+n9QSOJc8tkz0ivtZo1o91doK0thSdfHZDmbP8DlodsPQc/uuyj3tU0tPfnX8gIoh1Jc96v0x1yjDvTsvgrn/Lkxgtvq4QOF+rM4Bz6SxW78N0720gVxVKj+roe+Gfn9ubbk9M5mILPQv3fYZuw+Kz83xvaJ7lSaQJsRBJR9MnG8Fm7Ez9b+S2euwiDBBXoIsszOp+rrArLX9NTejMPoVOnR0k/OHBIsLcrX9umA0J9jYuG9djLLBwdsm8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:23:22.5478 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 392121d8-5804-46a7-33c2-08df54a8528a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000046.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8818
Subject: [Buildroot] [PATCH v1 1/3] boot/xilinx-scmi-server: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Neal Frager via buildroot <buildroot@buildroot.org>
Reply-To: Neal Frager <neal.frager@amd.com>
Cc: ibai.erkiaga-elorza@amd.com, luca.ceresoli@bootlin.com,
 Neal Frager <neal.frager@amd.com>, brandon.maier@collins.com, ju.o@free.fr,
 thomas.petazzoni@bootlin.com, arnout@rnout.be, romain.naour@smile.fr,
 michal.simek@amd.com, romain.naour@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xilinx Versal2 devices add a new SCMI server feature to the
arm-trusted-firmware. Add a package to download and extract the
Xilinx scmi-server sources to be built with the arm-trusted-firmware when
building for a Xilinx Versal2 device. Starting with release version
xilinx_v2026.2, u-boot will use this SCMI server by default, so it needs
to be included in the build.

More information about the scmi-server can be found here:
https://github.com/Xilinx/scmi-server/blob/main/README.md

Signed-off-by: Neal Frager <neal.frager@amd.com>
---
 boot/Config.in                                |  1 +
 boot/xilinx-scmi-server/Config.in             | 19 +++++++++++++++++++
 boot/xilinx-scmi-server/xilinx-scmi-server.mk | 14 ++++++++++++++
 .../xilinx_v2026.2/xilinx-scmi-server.hash    |  5 +++++
 4 files changed, 39 insertions(+)
 create mode 100644 boot/xilinx-scmi-server/Config.in
 create mode 100644 boot/xilinx-scmi-server/xilinx-scmi-server.mk
 create mode 100644 boot/xilinx-scmi-server/xilinx_v2026.2/xilinx-scmi-server.hash

diff --git a/boot/Config.in b/boot/Config.in
index d73d221431..8de57276dd 100644
--- a/boot/Config.in
+++ b/boot/Config.in
@@ -31,6 +31,7 @@ source "boot/vexpress-firmware/Config.in"
 if BR2_TARGET_XILINX_FIRMWARE_ARCH_SUPPORTS
 source "boot/xilinx-embeddedsw/Config.in"
 source "boot/xilinx-prebuilt/Config.in"
+source "boot/xilinx-scmi-server/Config.in"
 endif
 
 endmenu
diff --git a/boot/xilinx-scmi-server/Config.in b/boot/xilinx-scmi-server/Config.in
new file mode 100644
index 0000000000..0d808c7ce0
--- /dev/null
+++ b/boot/xilinx-scmi-server/Config.in
@@ -0,0 +1,19 @@
+menuconfig BR2_TARGET_XILINX_SCMI_SERVER
+	bool "xilinx-scmi-server"
+	depends on BR2_cortex_a78
+	help
+	  Download and extract xilinx-scmi-server package for use
+	  with arm-trusted-firmware when building for the xilinx
+	  versal2 platform.
+
+if BR2_TARGET_XILINX_SCMI_SERVER
+
+config BR2_TARGET_XILINX_SCMI_SERVER_VERSION
+	string "scmi-server version"
+	default "xilinx_v2026.2"
+	help
+	  Release version of Xilinx scmi-server.
+	  Must be xilinx_v2026.2 or newer.
+	  Should match arm-trusted-firmware version.
+
+endif # BR2_TARGET_XILINX_SCMI_SERVER
diff --git a/boot/xilinx-scmi-server/xilinx-scmi-server.mk b/boot/xilinx-scmi-server/xilinx-scmi-server.mk
new file mode 100644
index 0000000000..45445af5a1
--- /dev/null
+++ b/boot/xilinx-scmi-server/xilinx-scmi-server.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# xilinx-scmi-server
+#
+################################################################################
+
+XILINX_SCMI_SERVER_VERSION = $(call qstrip,$(BR2_TARGET_XILINX_SCMI_SERVER_VERSION))
+XILINX_SCMI_SERVER_SITE = $(call github,Xilinx,scmi-server,$(XILINX_SCMI_SERVER_VERSION))
+XILINX_SCMI_SERVER_LICENSE = BSD-3-Clause
+XILINX_SCMI_SERVER_LICENSE_FILES = LICENSE
+XILINX_SCMI_SERVER_INSTALL_TARGET = NO
+XILINX_SCMI_SERVER_INSTALL_IMAGES = NO
+
+$(eval $(generic-package))
diff --git a/boot/xilinx-scmi-server/xilinx_v2026.2/xilinx-scmi-server.hash b/boot/xilinx-scmi-server/xilinx_v2026.2/xilinx-scmi-server.hash
new file mode 100644
index 0000000000..4a55bb6379
--- /dev/null
+++ b/boot/xilinx-scmi-server/xilinx_v2026.2/xilinx-scmi-server.hash
@@ -0,0 +1,5 @@
+# Locally calculated
+sha256  139553eea3e8814c6be6f0d753538574b2970f85de2fa798b678a289666b66c4  xilinx-scmi-server-xilinx_v2026.2.tar.gz
+
+# Locally calculated
+sha256  918aaacd288043dc2a7672594734c93af21646d11d94caa2607c6d2b8bea17e5  LICENSE
-- 
2.25.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
