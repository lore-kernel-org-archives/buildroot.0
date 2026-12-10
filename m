Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528B9606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pVevu8Yc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ONKvOqzE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D721605D1;
	Thu, 10 Dec 2026 11:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kwvGRkXArNQ9; Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 237B7605D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903601;
	b=YHTcDnxZG3FdtC5hyTBebH4KwJui4cReTtuIueJK5Oeh1qtva10lVxqzjDhOjn0Yw9CX
	 oQL3mb18FNydYVKOfYLSVqcdNX5ji6JwVvK5xWZLKfv/PmhQQxlvVgCcVySIrZinqIwR6
	 BAsZep5TfSkUwrzck8l8+9Vp/6os61aUqZkEliaVSaGaUo7mLzBiC3qrDAU7+xbAxTVR0
	 WtNWGsWEUWtFs/MQThkgWO4NW94avWtAvdOMNKsR8e3vGIqgoqd2UcN02lfl5BpFG3mtF
	 4Ql/J09+e3xcfNO8Qq87kzIpF1UNAiipnDd7wQxa9ESkeUqeVi8gyVk7g/DTMetG/Dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=iV4LxGRQhrDOnUtm3odEGdIDfrU+8TmyglDdOJpUy8g=;
	b=I/cQsJjJoSPoMx62BF5rBK9czzekAHboWDW2cYiGmjHY8VzzZ8HCYHz1PxBcQIexko8/
	 hRFApywT5CQH4kPXTOhWfjRdhxJ2kCRLnhIFL7Yc9VKeDp8XUvYNBAGvLG8OUGNgPfp+H
	 mLQ0mniCTFiTFhzVeqBtmHBsI0Ost5b5JUQjayZwOGACXyyMx38B1JqLZlh1aFnMRyoEg
	 2x2HORoaA2/B90t6k0S+rV9BZsCcOyYHCz/VJti7b9jbVZo3dofkDnuZcXllnVhnm/Vns
	 fV2SaDrcT32VVR1Q8NWOcIjLMDoUMwX29KEWUXHtZsfPU576cc9szphChx8anZVVVkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ONKvOqzE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796903601;
	bh=iV4LxGRQhrDOnUtm3odEGdIDfrU+8TmyglDdOJpUy8g=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pVevu8YcH1023deb/tgdHO4nggtxOkb3cF4rE8voyW5lARKXxscBCb8nstjsYBusH
	 22m6ZyYZuxubeMdrYKe4llLnng3nhLCgKAUszeuhpJYPn9Lc17FJzVAR5ww2ofUxbK
	 E07gX4zXOlDr9o/Oc9fJeZMjb/5pSguPCTCE4nIdt25w02f81+hMEaMFSTvTt6zBBU
	 XKDtAdmCAbXRRa7CI+G5cc4vfiLwAaD1ByIOVJjU2FJkXkKL5+znUrqafsi3WkPTdk
	 aQ1WimkNkdgZktP5wfj3wmkncqOoSgtQU7hV0wE0Av7o2uqZd4fse5jSWtv72i7rRI
	 aC6Rs3icGOSjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 237B7605D5;
	Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8AE12FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9EBB8605D1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Uc8_QzlRoaW for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D7931605D5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=radu.pascale@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=ONKvOqzE
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D7931605D5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eEG1TqGrPgs95h9ZQFcuKznBeu73uKrlj2Tspt2O1sM=;
 b=ONKvOqzEbub1NnO9TNL+EsPa4/+MZ7VxQO+zmzkYjFwGVZSDBy2dQ81HMuabTmJUUbk/cDxf8YFK5URjUk7tJsj3xt54XVOUJqbCmpFvOn9xmkOSJx+vKBBhyqSiGXVYlDsWVWikTFAuUKzs/PM1+FuL0czsxbP8XnSurPCRvwJnnBIXY12Yaf/sJykRJKPt+Y2n2r0w+6mv2I/EkqRoZbu3kZUR8wG+3rt4MvX7tby0hZo22YRyxjXdSysCJ3IsK5MmAfnrH81Is7cn0NK8ksIDEuxEUJVuU+LixeyVqETQ6JLqVGigPpAIl34ZfEzBIAo3ETUcT8Wo8pZTXZjKZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by PA4PR04MB7934.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 11:53:12 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:53:11 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: buildroot@buildroot.org
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>,
 Radu Pascale <radu.pascale@nxp.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Thu, 10 Dec 2026 13:54:19 +0200
Message-ID: <20261210115423.1284837-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
X-ClientProxiedBy: AS4PR10CA0019.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d8::19) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|PA4PR04MB7934:EE_
X-MS-PublicTrafficType: Email
client-request-id: d56d3432-e1e0-4d21-aba8-6e81d1d4d389
request-id: ae309920-7228-457d-21ca-08df56b42a97
X-MS-Office365-Filtering-Correlation-Id: ae309920-7228-457d-21ca-08df56b42a97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|19092799006|18002099003|10067099003|261022115727099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: BSGRX8+GDwOAWpfYugG0cc2qHbgAuK39vOwEqJe+xOuPCr4lJb2s8+K4sUrVlrbfN0c2htuOv92z62RcxzKrIjiC8AHNsqEKnrmvmHNjNQHEAhQY+y0eCCYuVq4oB/G42qLt2NedfpZFVsFkFg6nUReDlrmAEXnWM9ESrqX5cAsIkzBAVKWPi3vglL8/M+jg769i9x7efqurDSDvAdWj0fTAe/rfv5d4AKHkLGnvrzNriBNzBCSSU2mr7Q+me6ujksgk148+Hyt0urm09mK9kCQTtsRNM0FXlI1z1f7xjVF9OuB2ZFxYgxD6hlQ0zVPbV28AXAT5TaQ8w/TeIP+k4K+Gy5SEwb4ai/ClU1BWzFm2u/5W+HG/IxT4IRIy8Sa3qRnmBauGjS70gh6KWuP/prNIRDFIf7H4yXm4jh3pBTd1exo4hmaXJsE45X9+xfImH0pZ/WVNqA5nCp0h9S4HdZjCQWFYkiyw8JzI6smMnXAAnMfbHnO9xnfpue1aFPEYxSKFedAE/mempRlfDAdNSVm/bobkkmNaIOK97RUkN1Oo5tM9rfL77o6umC1hZwg0nORodJr5lAG5Ua3aPcyJYkJf2dA7M3cGvLlZZu8HeGbOMrHharRxcWhOp4NLTtzb7J5P2ON4u9AY5pg5+ZMqELnwmnStt71tKcUTgkFk+mo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(19092799006)(18002099003)(10067099003)(261022115727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kSOTjo+m7luFqfWjW0ikRkFOf0iFgLMI+BDbk68KZ1VXsXD9wNwY5WhIPvIr?=
 =?us-ascii?Q?kpIfZQQyoUbbG3qNSiXGoA3s+kqaZo6VXK87tSHRfzPR3fhl/h0+5ZIl5nrq?=
 =?us-ascii?Q?xo5Ds3tZPPJGOXDgg9U181dL5uA4GrlQ24SODpR18zP2djzcw8JQwOk8CKZd?=
 =?us-ascii?Q?jOONRsf4Ud+ZURhNkZooTMqVBSEkF4+Wt8kaMHITLx01m9X0B4+Rls+Nhm+9?=
 =?us-ascii?Q?eFJJbP7PAQzz0OMSy5hNVzAtPkJ5ULMx8e4zzXdfKJQdAqSuWYHV+CIPNnEj?=
 =?us-ascii?Q?hgXZYHkKg8eHia/0o/dyHNNEmBwonrltd9efaa/Gsdtc3vAoMMG7fjfpxvc8?=
 =?us-ascii?Q?fiGmxCqYvqe4eGfDUoY2MLpr8dkYyfWspH0+wHhlskoB61AFoAQam5hDW+aP?=
 =?us-ascii?Q?QFbJyekyCNdvl3lDO3J5vDma1vmqo7Gn8mg9McsxmR425WmQx/BwO7fq/ggi?=
 =?us-ascii?Q?DnlQRLHsa8cmz/+myB0UusBNPTcGhd4BTSwBhG1NZ98UM8y6mp6/Z3XJFQfe?=
 =?us-ascii?Q?CheAV2L5On1Fr4oj+k56UDb46QtdDjhJWgyKBYvF3TjVvOyfjUAGr98eBk6y?=
 =?us-ascii?Q?NcqDCEH9+6qufQ74brTsFm4SgMXDqOPcNKovT0jHJUAIiUQOTUzuxdFX9DJy?=
 =?us-ascii?Q?wDOPFg4SsTw3vOXiM5VhxFGakudj+zJbcmMXoS3XLV+lt7f3FhY1KdOb0RjN?=
 =?us-ascii?Q?4/HfZ3+GvtVWgB0iNd0ca0GMy+0pl98k0wUfA/Pzfudb8GcvW7A1ufUtetN6?=
 =?us-ascii?Q?Z4evxEQaj9j0CcRyscM0/zi2Tw4Td2JHnCJ48Cn37lsCzLr8cqEl/JP6ig46?=
 =?us-ascii?Q?Lperaq7kbsJBeCqNEXphJ/Ls0Lz0ueeLxYJV4PISsrIsZn5W3LwH2BJAidCS?=
 =?us-ascii?Q?gPNl3DBYC1GBjhvocmHlutG76deBSnZ5qU8Zf6z8OEO38YAVXerbZZtCtBhT?=
 =?us-ascii?Q?+d6m8Xff6numpSSnvkrkHkPdPu4BXxSx8pFJ9k8cw5pSG+ENmCqUpgraFXBB?=
 =?us-ascii?Q?aSXBc3QIh/KQhwdrOFcEjKDb6uv1/LHholiCFbfdUWKxnCmhxc+kEZBk9A/G?=
 =?us-ascii?Q?sxJNKk2UTLCXvQQDuWmyJ3FK8r441hS8PP+Uj2K5FlJiGm5EdK3+8cqhOhDE?=
 =?us-ascii?Q?XyrfamLydBJJxtUvSl9WT8cPyas7MUQLwNKFCayvNveU+DgOdh3h5mZSSUcg?=
 =?us-ascii?Q?Ybo7jNSADxciwSZa1aZiT260cssnLI8RjllBbmQJy1oNKpm7L0sZbezCrpaj?=
 =?us-ascii?Q?oy9PjNT22m3kzL5gSFc/i7MdhrZFFEpXua0X6mrtdeEWL0sBFCVpOzDIyyuM?=
 =?us-ascii?Q?kx0fgAihv7gEVywMudA5mEM6cCHSm9uUAMxybUGS6pPG+I5URg6mYAoyM5Ba?=
 =?us-ascii?Q?1z6a24QtxLs6liKknNJRzo6iQCTGfkvfjncKzTozRg9LDsk1TQG50Wj3byKk?=
 =?us-ascii?Q?gbMhv1R5tn485HhCvIzhH+RF8KsD5ApuXFRnJJed9VyV3Tg0AeySxxVlhjRH?=
 =?us-ascii?Q?UVWuOOxnav4Wg4gYFumTe7PxYHcCdhmu4ZW5+uX2Dry+akptixKEU2inGjhz?=
 =?us-ascii?Q?oaE0AZl6fz2yxpZLpevaDVc9ujlqt4nFukJd876EpCCc2PH9oZs8DWzx5AX5?=
 =?us-ascii?Q?cpTdGPOn4q3e6t75d9DE4Ihw82onjz+JDTlUPZ6zWHW/sQbJHbLuBTrb61Sd?=
 =?us-ascii?Q?6d9hAhzo4SGPetv1Klw5L9Z2XpsBDqvGEn0dkg8xugqmaDNLckWO7oql46vO?=
 =?us-ascii?Q?5LUcApdR0Q=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae309920-7228-457d-21ca-08df56b42a97
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:53:11.9288 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GKNfxywBL4Yfi/BptmBA3de5nvAC36A7mSwvhFLAwAvd6lqEWNJTc99IfSYmGZCsYolqYLoBkUJxy7pCgl+98g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7934
Subject: [Buildroot] [PATCH 0/4] Add QEMU i.MX95 EVK defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These patches add support for a defconfig that can be used with
the imx95-evk QEMU machine. The machine is not yet upstreamed in
QEMU as the usage documentation depends on Buildroot support.
However, the QEMU patches are ready as well and will be sent once
Buildroot is validated.

The first three patches extend the imx-sm package to allow
customization of SM as needed by QEMU. The last one is the defconfig.

The resulting sdcard image was tested with the imx95-evk machine
and it executes the full i.MX95 bootflow up to Linux.

Radu Pascale (3):
  package/freescale-imx/imx-sm: add custom version option
  package/freescale-imx/imx-sm: add custom configuration file option
  package/freescale-imx/imx-sm: install m33_rom.bin when it is built

Simona Toaca (1):
  configs/qemu_imx95evk: new defconfig

 DEVELOPERS                                    |    8 +
 .../linux/freescale/imx95-19x19-evk-qemu.dts  |  170 +++
 .../dts/uboot/imx95-19x19-evk-qemu.dts        |   82 ++
 board/freescale/imx95evk-qemu/linux.fragment  |    1 +
 board/freescale/imx95evk-qemu/mx95stub.cfg    | 1001 +++++++++++++++++
 .../0001-Remove-ELE-info.patch                |   27 +
 .../0002-Remove-errata-report.patch           |   27 +
 ...es-to-be-able-to-run-Hafnium-on-QEMU.patch |  178 +++
 .../arm-trusted-firmware.hash                 |    2 +
 ...to-include-necessary-data-for-boot-i.patch |   86 ++
 ...0002-Remove-V2X-and-ELE-related-code.patch |   29 +
 ...0003-Abort-ELE-when-the-SoC-has-none.patch |   29 +
 .../imx95evk-qemu/patches/linux/linux.hash    |    2 +
 .../patches/uboot/0001-Remove-ELE-info.patch  |   43 +
 .../imx95evk-qemu/patches/uboot/uboot.hash    |    2 +
 board/freescale/imx95evk-qemu/post-image.sh   |   20 +
 board/freescale/imx95evk-qemu/readme.txt      |   45 +
 board/freescale/imx95evk-qemu/uboot.fragment  |   32 +
 configs/qemu_imx95evk_defconfig               |   57 +
 package/freescale-imx/imx-sm/Config.in        |   34 +
 package/freescale-imx/imx-sm/imx-sm.mk        |   19 +-
 21 files changed, 1893 insertions(+), 1 deletion(-)
 create mode 100644 board/freescale/imx95evk-qemu/dts/linux/freescale/imx95-19x19-evk-qemu.dts
 create mode 100644 board/freescale/imx95evk-qemu/dts/uboot/imx95-19x19-evk-qemu.dts
 create mode 100644 board/freescale/imx95evk-qemu/linux.fragment
 create mode 100644 board/freescale/imx95evk-qemu/mx95stub.cfg
 create mode 100644 board/freescale/imx95evk-qemu/patches/arm-trusted-firmware/0001-Remove-ELE-info.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/arm-trusted-firmware/0002-Remove-errata-report.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/arm-trusted-firmware/0003-Add-changes-to-be-able-to-run-Hafnium-on-QEMU.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/arm-trusted-firmware/arm-trusted-firmware.hash
 create mode 100644 board/freescale/imx95evk-qemu/patches/imx-sm/0001-Modify-ROM-stub-to-include-necessary-data-for-boot-i.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/imx-sm/0002-Remove-V2X-and-ELE-related-code.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/imx-sm/0003-Abort-ELE-when-the-SoC-has-none.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/linux/linux.hash
 create mode 100644 board/freescale/imx95evk-qemu/patches/uboot/0001-Remove-ELE-info.patch
 create mode 100644 board/freescale/imx95evk-qemu/patches/uboot/uboot.hash
 create mode 100755 board/freescale/imx95evk-qemu/post-image.sh
 create mode 100644 board/freescale/imx95evk-qemu/readme.txt
 create mode 100644 board/freescale/imx95evk-qemu/uboot.fragment
 create mode 100644 configs/qemu_imx95evk_defconfig

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
