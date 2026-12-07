Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DB2606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 21:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dt1O73Tn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58C5D405FF;
	Mon,  7 Dec 2026 21:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KKG6LKm0_oEG; Mon,  7 Dec 2026 21:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 91D0F405A6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796678620;
	b=ReROcenG9x02rKLRHUeOX1Hrg3+Fs4QcK90xI5Oh9twMN9xfueRxwu1yYylJwdH2Fivq
	 MDl+DhIznhB5oLh2MWH5vwIbN7As7PVvVow17Z/+WWDnyrT1VymcJ/NJmJYFlaEm/wIBI
	 gq+ug1P2c+NgrgDhZ45Ui4Pp/DrMersLEm7Dqi+yuDA3sIYJwdo7JEtXwZU3ijWKOLTWQ
	 JnaGjf0YbtT7Bd/d73aEI7cEv8bVBJQGTdbrUNbb+VpxlJ0XNJQKO53TiwgqJ6+Xief+u
	 SAefLWbpP+IVK3SyLZzm5Vx1pTPoLYFd0NgGrTVT3ZT0zbZ5ixBSnSkW/OPYQ+SInCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796678620;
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
	bh=cmdYDkR5eloLVPasY7fUoz436CZM+RO3AXfWKHo9paY=;
	b=ae6YdDW1CGowKRy75HnlVsiOrOiK1xxLOvIS6UTK1YEQONAmq3hm1sJiAF21yT/duCWc
	 ifFsxXyAYcR8qahqfT4KxFBcSLNd3lQZ7g78oM0WixIDBe5sIVcLV/4tmj6RXhscudxZv
	 2WlhH/7cYV+/R+2hA1zE76ZzJFN3F8qQ2huPiDAKvbXkkCaikojjmAle2fMPwQ4e8MZkv
	 o+jACoWATvtOjYAjwqgl73Jq6E4MLB6cbA6uxkH/XrgbOxrEsrKnfKD0rzIUjAsRsDV2T
	 HWk9LWk8M1/+pmJZwKjngFQ5Nvv0GoiabB7Wk0ZIunE9gxWlX/4OOqXZt6KRi6w3d1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796678620;
	bh=cmdYDkR5eloLVPasY7fUoz436CZM+RO3AXfWKHo9paY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=dt1O73TnSog+0W9R4+VDHkL5U/re/lR+vbN01PdQkY9/maVWN6JelrvxDMxEJWjMa
	 /uM0lsB4+pL3bOQUDexw90ZXmDwEnD76Ho2VxnJmmJFoBpnC1HsiA6fW+BIsSQN3l3
	 9Niqx1yEHIHkIAqsVTsEKCtgpA6hH+MvnjOlXgfSL2qSASHEsEX6+BCNFPH2+jJqZo
	 4oOlE3Q2nwe3ktsQgAtdiFC34jgB1GkQC+Tth8OFFq6ORn7eR+vNvrzN6ahc+ItFUG
	 S/h9NEeELLRdXMEnKbXjZtW6qpjuNFxqLpOjuyrmFYNYr/UtaobXzsM356y3LwMVhn
	 yh7tRHf0ADI1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91D0F405A6;
	Mon,  7 Dec 2026 21:23:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 11E12B6C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 03FF9405A6
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eMCDK4ET_BB4 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 21:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 501F44054B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10d::3;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 501F44054B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:23:36 +0000 (UTC)
Received: from BN9PR03CA0433.namprd03.prod.outlook.com (2603:10b6:408:113::18)
 by MW6PR12MB8914.namprd12.prod.outlook.com (2603:10b6:303:244::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:23:30 +0000
Received: from IA0PEPF00000042.namprd04.prod.outlook.com
 (2603:10b6:408:113:cafe::5f) by BN9PR03CA0433.outlook.office365.com
 (2603:10b6:408:113::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 21:23:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 IA0PEPF00000042.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 21:23:30 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:23:29 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:23:28 -0600
Received: from xirengwts09.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 15:23:27 -0600
To: <buildroot@buildroot.org>
Date: Mon, 7 Dec 2026 21:23:16 +0000
Message-ID: <20261207212316.965032-3-neal.frager@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207212316.965032-1-neal.frager@amd.com>
References: <20261207212316.965032-1-neal.frager@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000042:EE_|MW6PR12MB8914:EE_
X-MS-Office365-Filtering-Correlation-Id: 22ace878-d53f-464b-47d7-08df54a856fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|11063799006|41080700001;
X-Microsoft-Antispam-Message-Info: RvRdv5i/Zn4CvYgm/ZQvmEVT0BhUzVpotFnjusDLk4IJZMoAdW8X1j/mItglLPi/KM8iJ5uAx79mIF8WsR+oE9os1u3crIUw76PI8NpDvvkbei1gvakFBrnl1STNgxGUCpSGDJsx5Vr2AVzsNChJ1QjTx8B2ql4CDS6ft8BfujeWcOflf30+c1ylBAP/wAKXW7CY6ykJArWcXEEjU7rvfROLjmHKNIdWm5fuSPgV0+OhsyY4YdyqSTQJBhCO3KBIEWibrZb1+m5EY/wHHZTH6c1UfCp27sPCEYrQxmVwW9DgMdTai/5Iz1xGTrDXMVKNH9/Xieu0n94TedNx0gdf0bMLOFhHNHXKeIAEAUHJqOmgoeWo7diLuZp4ge+5/ZMAYFQgn3Zdy5nJQ81B9wR758K4ibNgwgw/SR1rIgjXV7pFjTGDFlmVpXZl+I0wTjfs+TN+9j/nI3zYn2exFeyPcTCoakxQwP7B4JWzIoXPufu6zsUb2E/G4a1uPDSJSIKriJMPYqIIHcVtZYHriRM8Wcfjou3UYkrY8j5bTD9ipfF4T4O5CCC6HK5EU/dittgXSdDV4pCcsZU+dNkMe+wX26KTroYCerrX0W31HmeUpl5sjHjm6OUP24/Dv6d57TMlKdUBonhXzaWRByMTHHcQ2FYGrFpEqNnffqv8S3xFjcUupXo2wDW4T6VAN0JZA3WvvmqNBn10TeKkRIh3kAo66Hy2I8MivNmg8nj/IHk/4QRi454L4Os+71oyG8hcoqDlKAYkKhyY5thZW4E+gmbWjA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(11063799006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3qkbNdNztp01qaJvxs1MCqp06++x1VzhXfunKLuLKvjC+Jb6jaMdcm5QBSHWx5GVPh0EwMp+46Nfx94FHHq27Exruldwtt0gGao7EdZEg+gLbagov0fOvPj/VrX8Ormo8k1grJFJ2dZ1dsozhs35GX5gfJ6lg6DrQZzZJ8cOQ+8NopuLY0WOdip/Q5cbTOQdB+Ba66lIpOz1VGSXkn16mlmZ8k6aZ9zEPpGqlBramAx+9wX2dQ7W7BAoVERnCgb4LacEcMx3uJFTKe3wwm08JcbvonUrCMQWvZJ5Dj319tWy/MO2SpJD4muRweICve5SSF4i0nedxK031N6Qoi+b31lIldbxfQuY0jSxcTeoByf+ypElg7f5ViGv2dAfVtZimaJ0eHWEehsrXkIFKlGrjhyRSS4r+yhsnOHSvVBKNO2E17WbN14+aUh/BQNOaUqJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:23:30.0077 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22ace878-d53f-464b-47d7-08df54a856fc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000042.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8914
Subject: [Buildroot] [PATCH v1 3/3] boot/arm-trusted-firmware: wire up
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

Wire up the xilinx-scmi-server package so that it is included in the
arm-trusted-firmware build when the selected platform is a versal2 device.

Signed-off-by: Neal Frager <neal.frager@amd.com>
---
 boot/arm-trusted-firmware/arm-trusted-firmware.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index 2aaa7e3d19..e3384ffde3 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -71,6 +71,11 @@ ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
 	HOSTLD="$(HOSTCC)" \
 	HOSTLDFLAGS="$(HOST_LDFLAGS)"
 
+ifeq ($(ARM_TRUSTED_FIRMWARE_PLATFORM),versal2)
+ARM_TRUSTED_FIRMWARE_DEPENDENCIES += xilinx-scmi-server
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += CUSTOM_PKG_PATH="$(XILINX_SCMI_SERVER_DIR)"
+endif
+
 ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_SSP),y)
 ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
 	ENABLE_STACK_PROTECTOR=$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_SSP_LEVEL))
-- 
2.25.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
