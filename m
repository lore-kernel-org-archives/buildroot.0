Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1E2606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lZs/v5xR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE68F606B0;
	Tue, 15 Dec 2026 09:21:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eSiohAECZPao; Tue, 15 Dec 2026 09:21:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6604606EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326480;
	b=eLpvSD1cMburvfZmqGDepuWdcwoNl/wxwcynIDw8w3BLoL731zg5yeDlbJXqGKGg8p9i
	 ZQAoL0ELh2Vs9ftAAzatKhmpLSdVbxglsARCp8Y+R5vgkgXJJN9LHBBciAhtsI7exxRYU
	 dFR6L4W4DWXJOA1s6BcHqokqaTQiBkM45HpIw2j+6EuZ5eJjxJWJQN+i0qxaRIj+jSgiI
	 KKZFWuzRGVySB8IFt05EHeFV3tiP7Dxu1XB2iqBGFc2vimD903fad7EXgcVpCj74TmHSq
	 bhaUC1jI6FWJ1YEBxn++lRLMOnDJqCruvqoOZuqAUFaZ67euWWwODcckCuLjjoMaVCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Received:To:Date:Message-ID:X-Mailer:MIME-Version:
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
	bh=v/usRyyk11TgzWE1CUQtdNSZf2CXphGJDp3cStcwFWw=;
	b=bMSumPokHqvXfzOBuL/unGGwLJnLVC1SmP0MdSlZ0uoUDuaslH7VoAVdadiK7zVA4mNW
	 yvDvRVuL5+6EakCPvbjKChFah3wGHl3KGhh6CKp/kHMr2fmfahbOuvNBDisbW2Z16y0so
	 NUBxy4xzIgNvouEJzV2c+rBvl6K880QcweSwMQw8Is9iBo19/z+lM4O9I5+L9nCeI9GDU
	 i5PpQXP/vF2vMqJwfiynWD4vTqlaRBZdU1PAgiIO4zFuN0/ClrJQOQGYKH5+FecSuRT7k
	 /gPQIQO12Eyk+YOwY0g8YY+V3MbYg2U7N65S8Mo1+64rdoa6z0dBLmTz/P6bvIGOzPA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797326480;
	bh=v/usRyyk11TgzWE1CUQtdNSZf2CXphGJDp3cStcwFWw=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=lZs/v5xRhQGe4H0HVFOS9e2TyZ4isvmu3a9LYUxCrE8bDffTzM+elhuIZcU1tBaIz
	 0gDPd8M55gPrzons1zsVoHOdTNLflul3+NqhMqxfEudV0YeF1ds00c+WwdcW/5oBsp
	 83WHVYGqdx7UKJ6ay5FncORkS0UTnm3CDGjpqMptTk1aMMAgJKKu9cBA0oTKAkdbB8
	 qKguXUYrvSerIZjQlYiwDN5tieWy0aqg+X1E6YbAUCzZRh0D1G2nFd1kHXC4dTHgod
	 E8NZ0twOySm0GcciD2jsFJBk+MFBNZN3M8+/IwptU0UQ1ovQQYCovtNXbKoTwXdnO7
	 YsUQcjX3REifQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6604606EA;
	Tue, 15 Dec 2026 09:21:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E403B364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D34C040652
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6a-O36jIhfCP for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 09:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8A4D40586
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D8A4D40586
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:16 +0000 (UTC)
Received: from MN2PR13CA0036.namprd13.prod.outlook.com (2603:10b6:208:160::48)
 by EAYPR12MB183417.namprd12.prod.outlook.com (2603:10b6:303:2f8::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:21:11 +0000
Received: from IA0PEPF0000003C.namprd03.prod.outlook.com
 (2603:10b6:208:160:cafe::15) by MN2PR13CA0036.outlook.office365.com
 (2603:10b6:208:160::48) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Tue, 15
 Dec 2026 09:21:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF0000003C.mail.protection.outlook.com (10.167.249.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:21:10 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 03:21:10 -0600
Received: from xirengwts09.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 03:21:08 -0600
To: <buildroot@buildroot.org>
Date: Tue, 15 Dec 2026 09:21:05 +0000
Message-ID: <20261215092107.1194159-1-neal.frager@amd.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003C:EE_|EAYPR12MB183417:EE_
X-MS-Office365-Filtering-Correlation-Id: 708b2bae-e087-46af-e5c8-08df5a8cc208
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261009223027099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261022075727099003|261022105027099003|11063799006|56012099006|13003099007|41080700001;
X-Microsoft-Antispam-Message-Info: WnvGHjavqgIISX7Icyvj9FygLBxT7AunllG5xubFAOv1MdBXXzkECC2hkQeTlRT2r5kgR62g9K15e50kxxXxIz898AiIM6oUwhME/sLqf7TOihNJ1Eq6vOY+2kDgnwcOVosIejeryjKYjz8qoBpKDCGRvD3VS1hJLNdE0b9NfYVhCgh8wUqWJFgjlTzjXCTp/iz9KgsomFThq7R64ZtXqSYJhTp2gQdoyWE+phKFeH6vQV0MfznDGDozBFSKH39AtyLGLSX8E5GdaNaxYjLHfDs3mYseuMvpuWI2EfCqPPsOz74LvPzW/kUctVARTF6Bntmyn0hyhg+L/e/KSMskDzbOFLWPdvHgLBSI3din0yaBIT2i9bFE/1NKtOAR9QLhnSqONGxDYl+7OdUPMzjWLmayLYJtmaTd0/GnXrF4KoK+x7J/3jucgS4gOQ8mj2nyJpJlRjAEmeutMAxjHmkoA10jS/jtJoEs1DmQCv1luaIRPYjidYduSAmPurxKni0184PV+/0lxGtd17FHBghP9aP/XWVbZnxWTwY/6GcbIwtgeqW58e4Pq9b2z8M70bOMg2Ee0bzxSrY89PoPGdngFSEwPTKJhlfX7BI1bjZxG4jizYlCCDcmqRbHWa7asRrA3vVqHEIXlnIIt2qpOY4W9h3GPLW1QKQ6X9b3FO4HeYgOhYXPQiEcwupmYn+OVtCKHhkRnBi19v90n2YOLA1Wj/pfk6fuXQtObcQGyq2bsIOw9ztHei8lNSfxZ/o+4ErWWe2xQ0bTi5GoriQS+JsDCg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261009223027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022075727099003)(261022105027099003)(11063799006)(56012099006)(13003099007)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aqHLfM3eNHTyRt25jGa9QqZpN7KKShwWnR636NHlxryB9ZKFzNgm8Qyp+6OfOcJKxQBAaQnD2Tg2yC1iMYD+aWiWoroa7PJwI2ocov6s8PFntH5AqZ0BOlLFD3rU3+n+xkjTw+8b+Oc3N6iFqYB0i4J2s0FstT8bCEtOJeQxtmXe08qZAusxY31oOXwwxPphcBct0ySKNzqSALCN2n6paARGDmLh+xJF/8UBwVxDVX0qCfeNK/eGkoZOOjsJH0SeZs9nedqHTRejOLw1SQA6E51K1r5szReOGI8/kpVM40sQPfTThui4b35quFAz2Dbh1xXvaA//GXW8fy9+uus6dZ8EW3mf5sPtvajGsp4ze99zfbOvlpHcsI2ix4wSRapNFwAzmdFG3NZOcync5g9K7EYa7AgJS/XkARNKFAaxIgKVrWUhnYoTgO9Uz0PKFzuz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:21:10.6745 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 708b2bae-e087-46af-e5c8-08df5a8cc208
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB183417
Subject: [Buildroot] [PATCH v2 1/3] boot/xilinx-scmi-server: new package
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
V1->V2:
- "XILINX_SCMI_SERVER_INSTALL_IMAGES = NO" is already default, so remove this
---
 boot/Config.in                                |  1 +
 boot/xilinx-scmi-server/Config.in             | 19 +++++++++++++++++++
 boot/xilinx-scmi-server/xilinx-scmi-server.mk | 13 +++++++++++++
 .../xilinx_v2026.2/xilinx-scmi-server.hash    |  5 +++++
 4 files changed, 38 insertions(+)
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
index 0000000000..66f6b3b3e4
--- /dev/null
+++ b/boot/xilinx-scmi-server/xilinx-scmi-server.mk
@@ -0,0 +1,13 @@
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
