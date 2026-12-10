Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8891606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qW/4cUaU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=PxLWv8Nl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 973BB81E63;
	Thu, 10 Dec 2026 11:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KsnfA5YkHSLa; Thu, 10 Dec 2026 11:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B227F81E7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903599;
	b=RDeme0QHdAUKs60c5ltUlL5OworrOprRy711QBgrrg1d95foJ4vdh0VQFCjR0fmpFY6h
	 0DPOlgNtnhnRuoaIgJfaKlazMe28lgjJU1q53Yvu6Ij2+AN6UMMVx5EL4VjvThnsMYZV8
	 VBZxzk8H637MXj+p+6Uwp+Ea1PYgcz5bno/mVMtBUo/ZSkZVYyl/qYAfayV9ppNw8VSbT
	 qQjENO7me9i0pXrVUO0rlHG1kgOYHUiWf36dpxnLTUZtRsfQJ1yjaGNl1BFDNi3nFLboh
	 Tcgnteox0lYwUwIPY2ozHZyLJ5ZzZS98VJnSlVK0j9JGxfMfjd3fEnLIlsWn5/LZ5ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=zS/UxYR++ocg8PxEd2pGc6HYuCVIY1NgTp2dUtBLbrU=;
	b=I57B5HSk52levEukaA+UlTPdARKFvE4hVaZVBX+Onbcxk1K3hNgic3rAfQ3E+qMaMGme
	 0qDCsFmqbQZyM6mCU4ZqSLTD4vMvotpwmHH4DLlkk6dgXIMepPgKtKHJ5oUF7fYZ7EQE3
	 HudEomqLrIV95inFkdyPjb32P1a76Bb1NbTJtOGENo9s7pMrJ4u8PhAJrGomvAOkyEtBk
	 1YLuaF1+4v1PYQDxQBV5FxCGgiGlKsIAc5LVmW4i+dcp3CQ+AlqvFOWf6Wxofjx36gWGA
	 977798Ly8oRbAtlbUS3H+5gJXvn9M0yG6JVA16rlxb0JBHHtrMqgcOT6UFIANVgMAfw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796903599;
	bh=zS/UxYR++ocg8PxEd2pGc6HYuCVIY1NgTp2dUtBLbrU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qW/4cUaUb7rnT1VRwt9/Jrjz718jHiKal4tCUPOeErhVG0BPJwYpXgH2FLG0k/Dmn
	 qk5726Z4r99X9jmylfh7lgG40bKIVOlWFLY0N1IwGGUbKAeIzSwm9ZXZYvRFEQXSBT
	 gN3ADWlnYGknpY6208lOq7lLGz9Ktv8JaoTQtXzXL8yMUk7wu78H2Q8eTcZ9277hJ3
	 ShAD6i8sL+3XDno+8Esh9oPQvtDvz6LsizYsMPyKtlrklzydH+BlVz/3j1Cchkzf9H
	 di79FhZmFVsJre7xk8THlTMo04v9yD72LIqrUjxjx2rKcVlBsg1frekaZF23dPYOf0
	 feuHpBmeRjTDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B227F81E7B;
	Thu, 10 Dec 2026 11:53:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73AD447A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 65BB5605D1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sn6VZgDlG7Sb for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B13B8605E5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=radu.pascale@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=PxLWv8Nl
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B13B8605E5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BtI7Q8DfAwE9H/QcPJWUgf+LvBUcSDHD6DS4vqiJVX0=;
 b=PxLWv8NlwK3ALfvnCm1OrFVAxTDRzyKAaoR0FWV196e0WzkF8pb6orE32zH4EVJGI8qcGgzjfR0MsOa7NZguayaqYnA7XDL3urjy/Xcve7NcDFI75tUx9DrBy4cxtLRM8VqGQbiXpm6dkfaXnikVDL4idhiKc9z2dBAPSPYYmpAxg0RXFPU9L9P3O/qk887KNwF+2t+MrNEsF7UX+eoc3jHnRdltUSM4RDJhPgl7CQJa+hTiZx9aoiQ5J9jZhUSVwb1XKOY/PWIv+hAy+ihIgmLsBvT+SmwBPmfjCX+etizL45TwKFY9MCDMwBkibEbXdUNiUhKoVwzFtrlTRifHIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AS8PR04MB8546.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 11:53:13 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:53:13 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: buildroot@buildroot.org
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>,
 Radu Pascale <radu.pascale@nxp.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Thu, 10 Dec 2026 13:54:20 +0200
Message-ID: <20261210115423.1284837-2-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115423.1284837-1-radu.pascale@nxp.com>
References: <20261210115423.1284837-1-radu.pascale@nxp.com>
X-ClientProxiedBy: AS4P191CA0016.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d9::11) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AS8PR04MB8546:EE_
X-MS-PublicTrafficType: Email
client-request-id: ab8c38f0-6971-401a-90a1-71ecd1402aca
request-id: bc488ed2-61c2-4761-7c73-08df56b42b9b
X-MS-Office365-Filtering-Correlation-Id: bc488ed2-61c2-4761-7c73-08df56b42b9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|10067099003|22082099003|18002099003|261102123227099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: qrWzdupiQxKTmM2WNmKxDsR5B4xClVpunsG5YirQKggnWdYCZeqTl2PxcGPi9ZVCw5zFTrz3u6Fj8juvCEukoLkZgyc3Q29DQErFTRmawp9E3j/hRk7Mb+KaUMFurbP1kn3q9KoQAFT/e+9EHTxpio0Sd6wb/Z/nlcuyByU2LvvrWUUU0f07/bZXisAT2j8eUy1ZFfRNq/Di4BMYXxhADgoEhI3ocLFiVg0Jzm2yJ7KC2+0DGX5p4JXMlGblexNSgIBw2fhWDxEYrVQjAylm1sO/UAEkU19DFQzK+OxUmXWOJTl30YiHd4XQqr3dH+U2kGVuHLHJ8tOzC76XzXcYaTGoWs+9DmlJ36wn/+evrxO3cYztmn2Hv48bc03UgyKBN35RPt5A2+PL3HpPuLTWzAwbJMGdMUCrZBgeBSxjYOS4z9L54UyDieVoDw/OkEfpad+qbX9PTdopr/Apas+gona0rxFQR4vOzGNpoT4xCpivVvqUsxKn136i6GJmCjVb4jTi/E3MU4F/zF68D1/J8uTRo35oPsIHRoeSuZ3J9tKaorz/CUVjyJRmlpoyWU3tGFZ7FF8P4OoAaj6qy8imY0Xxnh0OTyCLAUV35x3X3wjUjjCwi/xIID/w8Hy7KCyDEXaPnWYAsI+TpCeyz0FzuaBc+P3dMjJvrT2m0KwyQuI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(10067099003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q031sAYu10vPumeIm86/BOdoKj3o8ZPf2lihz/WN/UFqpcU6FCAK1YxBGmGk?=
 =?us-ascii?Q?/Czd1rBYCgIicvIABIbqlcbd09tGRqIqaQ2fyqqaj7CLpkX83rfOpCvfGf0/?=
 =?us-ascii?Q?0AP3v0ocpMlQxgViDl+4DkuAI0UJoBJp7/PIfrVHpfsXLiNsGti8LvnUen3z?=
 =?us-ascii?Q?1qAeQkdfVsMZdjiNezm3dtGa6ud20zoNqrjxczZsEeNDdWm+3XSY9dOMjmmB?=
 =?us-ascii?Q?dtb7RYVc9YW3GyOHoVqR/yGJUq0sygvz/r3ke3BXJySmXSwDMONTbDSwkxK1?=
 =?us-ascii?Q?QVmegFQvPnhxRAh64f/zN13xkTRrWcVQF4WoBIeErFHKGREVzeDAay+n2/sf?=
 =?us-ascii?Q?VoI8W/hwUi5P7CNsxz+PhcWP/N6+hTRqc9YrpFLVBZg9yGnfNHdo7OA3pGai?=
 =?us-ascii?Q?YhIR9GH8cWBr55fE/HLb5a3KiAX4EsFZ1w07EYCNakcvDv6RpaUnq+6GVvMx?=
 =?us-ascii?Q?ChlTQJ/20VuaiAplvHp1o2eFEtq2U32qmj8PBp0NR1Vz5q2pNLHvTckKSlEV?=
 =?us-ascii?Q?OOKvf2lcxwlH+WkJWlbQj/1CIM35019XC80zO9cNQtzi1P3LF+kkqwgFqWiO?=
 =?us-ascii?Q?lz9qTtaFkL2jTncz+IUYIInmUQz7gQf18US704hDZlcXWOzgR4b7DPUiFEzt?=
 =?us-ascii?Q?PUtREcwFg952wFe2q3sqXUEaE3hFSur6mVBqUqYlloFNX2NgXqYjgr5Umk7l?=
 =?us-ascii?Q?Rq2zVxZltPBGAHYNxKRmTVmFo2gzZqEltL9xieTTGZVDH0OeN3yEIYG0pn6A?=
 =?us-ascii?Q?SrtNi7uBmH73m7S+3HceizfTVyLbt4C5xAPmQlSbTyW7JIO1nKMqIVGD8xWI?=
 =?us-ascii?Q?tmjtPHctZYaCZAx5YbfO2jj7SPIVQF3P9CG49fPYID26OtbEJPBQY3J88Yqn?=
 =?us-ascii?Q?L5XoK/a38TuQAhhE/RWEE4y3ISMU/A+vrSa61AnznMygm1gj6La0iI1vj80r?=
 =?us-ascii?Q?WTyOejcjMD/QAlpyomygeKtbZH40R2/wuUtQ56wB7n65Q5MdPQ3zdJJ3ie4S?=
 =?us-ascii?Q?ZtKaRyVmQ4lYuVhwstsaC92VZMISDLglIEQK3rZ+l4KI4bOTRvTSlyCvmQkO?=
 =?us-ascii?Q?bn8ThLrWb4DDGG49d8RPY88K9iIlIWMZTh7vYWWxkY1v8XdFP0Qu4AexgVOY?=
 =?us-ascii?Q?oJ0Ud/hMp9ZtjAitsdWmUo8EyQXEeI77eBapCWBdwQDMdwH/vo91NvD3vGCg?=
 =?us-ascii?Q?RRjMOJ4ENH9YpP0jFJMVtYZu2c0xYJT3cId7V0F4llmBfQ6u/sBLaLI/mjCN?=
 =?us-ascii?Q?c/VShZhSdbI6W5SPPcEJXmrDgOvjqElpad9ajI1w833bfToxoAMDh8J7nZ+a?=
 =?us-ascii?Q?ulJozP4GRLD/E1yHgqioH7RIf1+boJ/Y67pFmBdvq7Dai1XqYjfeLU/4+AYN?=
 =?us-ascii?Q?kJBHuez5s5QnQcoDgAEXGFkpVJfB5mP/sIfOIQ4lOkYQHYgfiGBJKP4Ei+3R?=
 =?us-ascii?Q?pgGJ6SUYmgGu4xi/DPhMfF/JpU6jwRINKuXSE224eBbyaYqg7NyEvWwTQwYR?=
 =?us-ascii?Q?IX/Zwf1KLa3/JTkbbonw79vgKakqT3UTXh1zbA03LWrcMNo6zeI95+1duSFA?=
 =?us-ascii?Q?LdHiNqB8WAJg+4WPwh/d3PX0AYIbqWThpLHbthBvQll1TDzgX3IEsLvk6UD4?=
 =?us-ascii?Q?oMDotZV15x7iaeF9QodOgLYTYj3Y4EyvTzyWnxAevefg8zdvMPB6n28h0UmF?=
 =?us-ascii?Q?g1y3Hiq5L3qfbFICde1p1HMu5vHi07NVDF+89nQz1B3Zi/J2qEIWEEjRc1Jc?=
 =?us-ascii?Q?Dfl8YCbffA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc488ed2-61c2-4761-7c73-08df56b42b9b
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:53:13.6705 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rGwlgBeXbqPx5w2HaPXUgewGE7G1vAB58oY95J7DXOsedduxJ/STeuFoA5DyaSU+D1KM0XzwreqmKUOfyXzXiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8546
Subject: [Buildroot] [PATCH 1/4] package/freescale-imx/imx-sm: add custom
 version option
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a choice between the default imx-sm version and a custom one
based on an official release tag so that you can select different
SM versions inside a defconfig.

Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 package/freescale-imx/imx-sm/Config.in | 28 ++++++++++++++++++++++++++
 package/freescale-imx/imx-sm/imx-sm.mk |  6 +++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/package/freescale-imx/imx-sm/Config.in b/package/freescale-imx/imx-sm/Config.in
index 244b4779f6..95d6d73af7 100644
--- a/package/freescale-imx/imx-sm/Config.in
+++ b/package/freescale-imx/imx-sm/Config.in
@@ -9,6 +9,34 @@ config BR2_PACKAGE_IMX_SM
 
 if BR2_PACKAGE_IMX_SM
 
+choice
+	prompt "imx-sm version"
+	default BR2_PACKAGE_IMX_SM_LATEST_VERSION
+	help
+	  Select the imx-sm version you want to use
+
+config BR2_PACKAGE_IMX_SM_LATEST_VERSION
+	bool "lf-6.18.37-2.1.0"
+
+config BR2_PACKAGE_IMX_SM_CUSTOM_VERSION
+	bool "Custom version"
+	help
+	  This option allows to use a specific release of imx-sm.
+
+endchoice
+
+config BR2_PACKAGE_IMX_SM_CUSTOM_VERSION_VALUE
+	string "imx-sm version"
+	depends on BR2_PACKAGE_IMX_SM_CUSTOM_VERSION
+	help
+	  imx-sm release tag, e.g. lf-6.18.37-2.1.0.
+
+config BR2_PACKAGE_IMX_SM_VERSION
+	string
+	default "lf-6.18.37-2.1.0" if BR2_PACKAGE_IMX_SM_LATEST_VERSION
+	default BR2_PACKAGE_IMX_SM_CUSTOM_VERSION_VALUE \
+		if BR2_PACKAGE_IMX_SM_CUSTOM_VERSION
+
 config BR2_PACKAGE_IMX_SM_CFG
 	string "Target configuration"
 	default "mx95evk"
diff --git a/package/freescale-imx/imx-sm/imx-sm.mk b/package/freescale-imx/imx-sm/imx-sm.mk
index 1bafa28c16..43b54cb038 100644
--- a/package/freescale-imx/imx-sm/imx-sm.mk
+++ b/package/freescale-imx/imx-sm/imx-sm.mk
@@ -4,11 +4,15 @@
 #
 ################################################################################
 
-IMX_SM_VERSION = lf-6.18.37-2.1.0
+IMX_SM_VERSION = $(call qstrip,$(BR2_PACKAGE_IMX_SM_VERSION))
 IMX_SM_SITE = $(call github,nxp-imx,imx-sm,$(IMX_SM_VERSION))
 IMX_SM_LICENSE = BSD-3-Clause
 IMX_SM_LICENSE_FILES = LICENSE.txt SCR.txt
 
+ifeq ($(BR2_PACKAGE_IMX_SM_CUSTOM_VERSION),y)
+BR_NO_CHECK_HASH_FOR += $(IMX_SM_SOURCE)
+endif
+
 IMX_SM_INSTALL_IMAGES = YES
 IMX_SM_INSTALL_TARGET = NO
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
