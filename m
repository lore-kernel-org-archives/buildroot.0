Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5960606A32D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 21:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C4Q00vw1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 851BA6066B;
	Mon,  7 Dec 2026 21:23:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R82Af2CovPts; Mon,  7 Dec 2026 21:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39EF660609
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796678619;
	b=anOeEkwnEZASG83K7nDnURSGgTagJymQK76yC/fiyhH+58UFaJ74T6Fbsm1/olgTpptx
	 FORK2RgAnaXa+MQ6jC9wC7AA/ot940+bVXY72iABZ4Svo5LWPgDnYIo3vJR0As3mw8nbm
	 +S6XIHuBPTn5P5p5b68WLey0Pbh2aIW72Mnqz6jz5qo0dCATPwg5HKVKUhN7XaBwhVyng
	 PrbKsCEJsgp4rNhJF9BT4XMVwZ7/aMiQPGUC7yK1FWN9IglkPr8yqPamrMnjAK5HMCw4G
	 6g8+EQ42rnQkwGx2Zgtg4VRBD8AFPLOdn8qWH6Do7ooo+JXvBKAuNIYzqPwT5lzUf5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796678619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Fu8UKNVnIoEm8R8TdiCo7R2R31wZzaaVHT7iSF2IOiM=;
	b=djh2isTuTonfXCFydCLX66s7BdAdqgCgtM/iW12cZ73c3DZllrFBnifprsbek/Cu6gn/
	 kvnL9xV+gIeRmsCc7B++7avHlQM5qVCKLzz1zvmCfUt3xoPEUXNpzRcoCTJXB+ilE50aE
	 5YiNq4DwYjkVL4dkDZDn9SZo6K3dVL4BF0FqQp7ZsRB71ayGHj6gJiH4YDZRqkYOG5WeC
	 CmRhAaO13Sgh/3hR9NyHg2xvsVGA3C5Dbx+hQQm8k1H0vAqoXB0mb+fba7KTtJtdXT91E
	 aFzBUkRToHYtopJIR7ydITnqp0+ZtwKkXqzYbQR9n4LVXvtoZxMrFQ1F8mwmyw36vCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796678619;
	bh=Fu8UKNVnIoEm8R8TdiCo7R2R31wZzaaVHT7iSF2IOiM=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=C4Q00vw1zgqftiw1QmLaB0s91VC29YFVvyoWUFcSdFA0kvURTHo77GZleptlD3ALL
	 MVs91wLUKcwABQ9wNYegoVbXsq7HqXUyRQQY843SZi8TBk932ab+TWYvyRb9/dfzUC
	 o1W5Qbw8DBnqRBIYxSVbfuc0Q2e8BeAlB5DsPk3GvBsycNQncaYgL46atJ87943+F+
	 WXge7VxrzjlTG+Lf9zoTIrFWHXn04vV5gwqnpbmmANPk/zQWTdi0lZfDrB31S3kt7t
	 F3mbqkRtx4spigPBajQfPNyIuKS1mCD9g04nJxN9bszhJN4vMq/+xEmR634bxAh00u
	 +WuuPF9dPkIfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39EF660609;
	Mon,  7 Dec 2026 21:23:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EFAA032A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D53EC60609
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dr5hcPiMxGFa for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 21:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B576A605F1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c100::f;
 helo=bl2pr02cu003.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazlp17011000f.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c100::f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B576A605F1
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:35 +0000 (UTC)
Received: from PH0PR07CA0050.namprd07.prod.outlook.com (2603:10b6:510:e::25)
 by IA0PR12MB9010.namprd12.prod.outlook.com (2603:10b6:208:48e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:23:29 +0000
Received: from PH7PEPF00000005.namprd04.prod.outlook.com
 (2603:10b6:510:e:cafe::a6) by PH0PR07CA0050.outlook.office365.com
 (2603:10b6:510:e::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Mon, 7
 Dec 2026 21:23:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH7PEPF00000005.mail.protection.outlook.com (10.167.243.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 21:23:28 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:23:25 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:23:25 -0600
Received: from xirengwts09.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 15:23:23 -0600
To: <buildroot@buildroot.org>
Date: Mon, 7 Dec 2026 21:23:15 +0000
Message-ID: <20261207212316.965032-2-neal.frager@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207212316.965032-1-neal.frager@amd.com>
References: <20261207212316.965032-1-neal.frager@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000005:EE_|IA0PR12MB9010:EE_
X-MS-Office365-Filtering-Correlation-Id: e6cbef47-9539-4100-0b42-08df54a85608
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261022075727099003|261102123227099003|261022115727099003|261021121427099003|261026121527099003|261009223027099003|11063799006|6133799003|41080700001;
X-Microsoft-Antispam-Message-Info: PihpiO33tz489LVX+ayaujT1+KMYWDYeGCgIyxZ4Hu+IBrnMpK07KAyFvkRwsJ3cGFBbM/UVCrVXSqueD8gkzBDD9CXzD6pg3FyM6RA3Xg9JVDIOi0TWYWOCNvsrNiIZoFqXmFXd+dGDCjfRT7BOVGIt6JZuVEjxI8OQaRI9Ba70g8XfCMhZmp2JlD9vyx5OyzFkeH4fYkUq2HdgEEZ1JfhPmA/uPvtPE3NQ7JtUAvd3SUPjYOPs5KXN5c8I5VlvroShJu/u2p5tbAOwbyazeXfAJydtpU56pdWdr1Fna2x3Eqw3c9VPusGl2zL1Po1AjeLu8MAfnsXkviBl0fsCrNqThKY7QkIIEsVyVjIqdXdvksISFEh8sDqSWIlv2LvYRf0/3MbtVGqxEBHCe0o+saF/eym4ysbGNrnWDNyWUP+5WG/jU+CYqHMchyFomHuECDn/VAwIINK281xYA0oFxHPngkrNEs7jyBFxmzQj28oA5u3psg+DUBmP2ho8f1VXe9FJ8aFwbwU5cV+35O2Vr1yfWs9UQYzDAB719uAQBIVY8nSJw3a8krm77+m1Q8iTilADQkYro1kn2fp7Vim7daSNV8WrLY1FfvXq5Gbyt6bfOHBHtIE1VwdYOFywbv2NNDY0+vw5t8rTsDsXS3CAiHvFXgu1DFzPmi+yHH7SPPus5lRU9iXSK9d1fgyXO7Ggk4iK+e+bBAJgK1vd6faXHaajog/SwUXMo7ZO4FBzjwW25TwyhthOwQcJyaDmNcHMx0vGztqZwUNK0dWTc0y8aw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261022115727099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OMt5O9VIwcMtcI7mK8i88XQu1/a0rafDsNTqR6S8Q9e68B9cjOhm1HKnT822ZcYAmkZTnwgXQfGUr7v3V9+FhWEMTWwry1Nc7ulaDaJrVwJTRY82MplnugnpQamOjFf3ozdThlGPg5jhEwTQvL40A6Apuy8FrnewQIBlqP8UQXh2OOLWSZtbzLZm3BEeYFSKaa/fWVXLhSh9ylpr4vkZjXGL8cpUwATQE2tsWkrLknFPkLmsHo29f7hImaaBDg0SI/pmV5rDIBN6o1pRbM/+bzEZkXPT5e25ki4vuSJpzgSCyMde/zBRbKucm/7lB7LMPL8r6PQA/saG/i9bBpEP+nI6vi7WEB4ElB2oIZtjOvh7zqz+cGoFIPhynGgwel3rxt/D6w9ohjrnUT2ulTcxI0uscMAl8cYRXWIfJvq7YaSA+bytI38saTQrqLAVF48t
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:23:28.3311 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e6cbef47-9539-4100-0b42-08df54a85608
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000005.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9010
Subject: [Buildroot] [PATCH v1 2/3] configs/versal2_vek385_defconfig: add
 xilinx-scmi-server package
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add xilinx-scmi-server package to the versal2_vek385_defconfig.

Signed-off-by: Neal Frager <neal.frager@amd.com>
---
 configs/versal2_vek385_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/versal2_vek385_defconfig b/configs/versal2_vek385_defconfig
index 3cb8868045..32885bd316 100644
--- a/configs/versal2_vek385_defconfig
+++ b/configs/versal2_vek385_defconfig
@@ -48,6 +48,7 @@ BR2_TARGET_XILINX_EMBEDDEDSW=y
 BR2_TARGET_XILINX_EMBEDDEDSW_VERSAL2_ASUFW=y
 BR2_TARGET_XILINX_EMBEDDEDSW_VERSAL2_PLM=y
 BR2_TARGET_XILINX_PREBUILT=y
+BR2_TARGET_XILINX_SCMI_SERVER=y
 BR2_PACKAGE_HOST_BOOTGEN=y
 BR2_PACKAGE_HOST_DOSFSTOOLS=y
 BR2_PACKAGE_HOST_GENIMAGE=y
-- 
2.25.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
