Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9BD606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=maAr5vIU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=TYTsQd1E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6239980AD6;
	Mon, 28 Dec 2026 09:35:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 56J48vbS89QC; Mon, 28 Dec 2026 09:35:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6736A80AE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450535;
	b=CfpohQcUItHaXQFB5QU9KoVBzeg4XDQaIAmIkBsO0Dgo1g+bxPNbcciLlNDF0AO9SV8g
	 +hrEdlD403dGLf9HdyN+SIDLaxKGBjnBjhiVlIa7+PUSf3OnTj3GspPU6pzGawS2Neaqd
	 Kl20lVtC7i/ltQ2NWEukvMB8TNsLreabCuAb7ag9rvf/xw8PFpbNnOFdFldVovI6Yth/3
	 LHLl+VDWclYEbvw8gsL9NTL23YBHfPXYeMwK5fLBw47psJ8pnEhZi32jw3NI6kU+z68v+
	 K1zypEVs+Hi2kgu5gEKOYJVYaYGtV3j/IvqsAZmi4d1d4eEsDJSSlAbTxdthRM5TYdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=3HtBjI/5rtTi+YdsuLK5jn5mr23+34CK4bev9Q2wP1U=;
	b=K2nRbhhNsOoKlNfL5JVrAH6F/pxBmBTF0sctiIwBU7/iGXI1ee+QxJ4ctlKtq9F4xkbV
	 rmYgFH15za34vl7VsRb5f1Kj1YpWqwOzzVHFOfiDjNYq4C/5sEjeZgoKIMyFZrtdtNbDI
	 6RJIoR8ZtzSK99rTC8zv2NiYYajlCsIt5fj2Q+UJfKnW2OIVHLnpr3RdAxCSFdsTVIrK0
	 pgyx5/HC1Jo9uiE66PfX6kqClbJ7voOZr2Et4K+pcYt0PFEOxQzLpYpXLL1c+Un+jMt4s
	 wg7s3Jvx5fC4EntFUvVs243cUhpx/RLVW8bZene8rwQ5TvYAcJzifFreFSQ2clIhkgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450535;
	bh=3HtBjI/5rtTi+YdsuLK5jn5mr23+34CK4bev9Q2wP1U=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=maAr5vIUyWSK8mz1uoDF/kQPak7vOY+KcvpzblUPM0ObSsab871netOqCONCCW70D
	 KKpDV8e2vFC2NcNx9DrDcVvrMJkRN0XQLsH3A34clsNSbisrkm1laR737dqaDImJk3
	 F3SE9RQXRn0Nt3Az8v524xUSlxJ/4nR7tAiods7uyB4rjn2SMcbd9IwCjkBaiNLfGm
	 /za5KADYpmuONK/ZFK0pErs2M2yQ1MKLbPQ5oiFkqMi7KgPc5pKSwPFjPEaRhY4Wxk
	 87QFuOfmdkW35Fe0o0o6ArBxVNUuvs/AoIFPYpY0F7sZuMyq7hxb41bXTKYenoIsrb
	 bqIf4XQ5ZWWoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6736A80AE7;
	Mon, 28 Dec 2026 09:35:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 651671A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4AD21400D6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t3RSQymDf7Q4 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C899C4008D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=TYTsQd1E
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C899C4008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AuAKxObxXPxhULbP/ZP3u/O29G8WHErQHnRIeGMjGlM=;
 b=TYTsQd1EV9HzuhG9TO58+Cs0k6b7GISYz5PljVwz8VOMoTfLPnigNoWeSEt+P1sautSDynBjskEbNGSIyoPU4ciZonSp4aAxP/Jp+9y146kZXsv7fd9END9BvJxKaEe9qsu8je4PnxAIJ+/4+T0fb2RBKGVtDldaksAOcPBe6MBWe6g6olvo4yu6iUeoVIsTQApTFAh3Vz2C8UqdSJmtZWauEzgXrEKtF5PWN6kvp1K/OKnHlm0Lam5X90fz3OAERFSU20Nn1NkNEFhSoPArevD8coBPbuQJlIOen+Y125Dke9B4ZF9+S+MkSJ0otrehmJvGVReRnw3f4cXGwtKBoA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0748.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:297::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 09:35:22 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:35:22 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Chris Packham <judge.packham@gmail.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 17:34:31 +0800
Message-ID: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
X-ClientProxiedBy: TP0P295CA0015.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::13) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gst-shark-v1-1-3d82c07dfd14@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0748:EE_
X-MS-Office365-Filtering-Correlation-Id: 8467781a-7adb-4b68-e1d2-08df64c5e508
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|23021999003|24121999003|22091999003|12121999013|6090799003|5062599005|261223233016899003|24021099003|51005399006|41001999006|5072599009|260925184616899003|19110799012|25010399006|4140399003|8060799015|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?N2w2bE9lUUFCWHg5Z0YzVEMzRFduc1dsdXFFcXdnNmp4NFF1ZW5LSFVWeHk2?=
 =?utf-8?B?bS84Z1VkdGp4ZHNRNEZYcDVHbnBYWFJyMzUxbFQ4aHVuOURyUVl2ZURDRVEv?=
 =?utf-8?B?czk2WjRvdVpLYWNFalpTQU9RSzNxTXg3QklkQ3Q0VkpMc3JKMGttb3dJeXVT?=
 =?utf-8?B?M0RMcjNyTUp3QmFrNy9vZjh3TFVxV1ZPR0FEbHR5UlZ3U0dRdjZyRTMwOGRW?=
 =?utf-8?B?RzVEODF6aCtXMDBRYlNzVFNXVnQ4K3RaLzZhZ25iS3RJTHpmV1l1Q2VHVm84?=
 =?utf-8?B?M2FlKzFiZWZ4NVB0VVlrNVNHa3d1QXZSVG1XZnkybTArSHpna05LSlJZVTA1?=
 =?utf-8?B?dVRDSHRZbEI4MVhHREdRWmhRY3BGdlNMNnUrajB6bFlRekM2VEVzK3hGdlk5?=
 =?utf-8?B?K3U2RWUrd2dQZllGTFk2cU1CMmVIMDRWY1A5YU5FT0JCd2d3bWhONmFkVDll?=
 =?utf-8?B?RUZhbVRBNzNpbEFDWnVuNXlaWVQ5NkFsTll2UGJZaW9aL1JReGRQMk14SEov?=
 =?utf-8?B?VElTd1JPbjYvYVdwbDUwZnpIWk1zNFpaSkpTNU5hYmJxK2Y3VklOMDlhSUdF?=
 =?utf-8?B?UnM3WExZaDJQSGZZQktMbXVXdTVSRkk4eE9ncS9yMXFYenFaUEtJdnJqc3ND?=
 =?utf-8?B?bzdTM3kyeUFnUVZaZDBzckM3VGNZT3dKWGMrUlpwVDMyRUZTd1Rwa0tGaGY0?=
 =?utf-8?B?dVk1d2NiNklQSjhkN1NTTnhhYlAzM2liOXphMkVnZFplUG1FU1NLd2hGWXpW?=
 =?utf-8?B?Wk1IckkvTWl3aHBtcFVTTFBNV1p0Rm5HbVFjZlhhTGJWYUptbG1lWkhKb1hU?=
 =?utf-8?B?eU1nMXVnZk9aYksyUnpmRitxY1pKQ2JySEcxOFZ6MG1vSDVCRWVXQ3VNcWdB?=
 =?utf-8?B?aUdxMHordzlTeTZwbkxjWldLY21YZFY4SldrUDZuRWcyN2RpSDBzNkNrdERQ?=
 =?utf-8?B?VS9CZ0p5cWxvVGM0MkJZNDlkMUpwOHI5N1Y3OUx5WUR2UGU2aTQ3cnJkUVZh?=
 =?utf-8?B?cHA0VmFJTUFPNTdlNFIwUlo0OVJBcnJhSlRraUJiQ3FubXd4TmE3NTFkTDRG?=
 =?utf-8?B?M0hFK3k1WmUxS2Znc2g0cDNzN0c4eWgzWFQ4N282UHNsK3dsbWdvN1BJQS9V?=
 =?utf-8?B?Mkk5TEJkS1Q1TGhnMVV5UCtRRElrWjdWcWZ1V25UM3VoSTlOREI3Wk5CbFkz?=
 =?utf-8?B?cC9iM3lPa1FucWpNYS9Iell2ZHMzTTVIb25xS1IwU29CRTNYWVRldWxCR0hP?=
 =?utf-8?B?YkhNUDJQeTZxZjJ2RkJZUWZRNXRUMVE4OFBUSkZWMzBXUCtrSGpyUHpxNGJG?=
 =?utf-8?B?QUpNWmtVT2lRcWZSQ1RMS0tJRHhRdnlxSFFzS1lmTFZVNzUyUFcyWHlSSS9n?=
 =?utf-8?B?V1l4T1hDQ0xZdG94dzR6ZW1Nc1dHVEk1a0JHRnF1ZnNCaDZJR3BYZkxPVjVh?=
 =?utf-8?B?R3Z1UDFMQ3RXSHQxRnM3eCtFY2huM2I4T3lnenpoc1lMaHp5UkdRMkFjNE84?=
 =?utf-8?B?cDlZRnEwYm5iSTc0UjUxUWRhbnJ0NkNnNlR4L2tsRUR0bEN0NDkyNXFTa0dG?=
 =?utf-8?B?bFkzNUVrbksxeEkwR2tpQk1ock4zZlJEV0JrRndlVjFobm8zSm45OFRIU01x?=
 =?utf-8?B?bUNJY0cycjdkTGpnYVBad0J4eFpZc3c9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VldxbVMrOFFvUENqbCsxcjVKOXlWOUdmcmlKL1EwNlp3OWpGR1cvZXRmNFQ1?=
 =?utf-8?B?c2tUT2xrbVc4ZE5ZV1BsWFZSODEvRVF1OVozN1RSZnpOVUhZQWo1dWc0YmJn?=
 =?utf-8?B?cmNjZENMWHNJR0pLSVY3Wk5IQWRudVArNy9vRDVuWThCT1JGUG1hczZvUUU3?=
 =?utf-8?B?K3FZaVd2RUROR1JDK3pjaHVGaUhyNjJ3RXpXMjVQQU5TZ3NkN1NxVElqSzFY?=
 =?utf-8?B?LzlES3RiTzNDMmR5SlZUTXFHRld1dHFkSXZYV1B4bk1nRFprUlJINEgwRjVk?=
 =?utf-8?B?Tm9HK2t5c1NkWjQ5Q0tGZTE3cmhLNWNkajkrNlN0K3RKOUJzRUo3V1pLZTQ2?=
 =?utf-8?B?MHk2VGlCK3lMdDNyWnV4c1dOQzZFSWI5OGU4U082RWdaR1AvTFRpK0VxV245?=
 =?utf-8?B?bFh5amk1V0d6emxEa0pQMnpZRU1OdWRiOE9DM1IyZmFTL1U2emdWWkg3UCtt?=
 =?utf-8?B?aU11RTVDNWlGaDFPOVY1eFVKWlQ3SWpkQWxLY0ZzQXQxWEdDcGlhV2tmS2Zj?=
 =?utf-8?B?cGNNdUlsYnp4TUE4U0s0bVZDSnRWNENQWTlwakdUamkyRVlCZVBwT1VYU1dY?=
 =?utf-8?B?Q2FlNG53RGNNTFFzaFBnU1JBUUpiVEdnWGJBcGU2MmNYbThqTjlSSkl2UUFM?=
 =?utf-8?B?U3VoTHVMQ1JyMFFjMzExNVovdncwY0lnOWJlcHNCMDdscUluQU8xaTJiZEJ4?=
 =?utf-8?B?Y1R6bm9oRy9aQWVZSEd0NVVmWng0eHVLeWpVSENiRHlHOGpPT2dGVld5WW1K?=
 =?utf-8?B?eHprbEg1Zy9td2lrSklaZVVvWVNaY0tVRUNXeGx4RVdKbDFNcnlpUzIzNWNr?=
 =?utf-8?B?dFVnOE1hM21FZWsyOXVnUHVobzIwMmxLRXd6am9PRjNQNEE2NjdKTnlpZnVt?=
 =?utf-8?B?TW9ydHFkc29TbnZETUxqaGRycVROek1Qcjk2Ui95Q0s5bURZamdldUpObUxU?=
 =?utf-8?B?UUJOLzNmVG40dk5KdVdPb1dyNnppRWcxbk1ScCsvM2M5dUMxNGh2MkdzQmgx?=
 =?utf-8?B?WXVCZWNmakxmVlB2cWN4aFQxam9NZHhVbXRtaXRKN3J2SHJGSEYxUW5GRHg2?=
 =?utf-8?B?ZEM3dlJPemVLbDhicHZsTkVLb1VGaWx4MW0vRzA1OHJaTytzVFhjL1N4alBv?=
 =?utf-8?B?MnVPanZNME16cGNkbFFLUU1FMGwvOUU4L0dTMk0vd0o5WjduaDJQdEVyYjFU?=
 =?utf-8?B?RjQvellVUld0eUVkR2V0MWxYYlhzOUkwUW81RUYzeER5V2kxcCs1N1FpbUNh?=
 =?utf-8?B?MGd1UkJBNWFObjY5YlV5OHhkYTd2MHdHV3QxWk5tNzVOYU1ScFFNZFhCM0Ez?=
 =?utf-8?B?VXZnbndNMzBKNjZaaHMxb3pkMkV4KzZqYjBEb0I0cWE5UjB6OEowdG1ZejFo?=
 =?utf-8?B?amlHREZTd2JKODQ4RXBJUG9ZakszOFltZlRxK1NCN3Q4TGxIb3BWdUNWTE9k?=
 =?utf-8?B?SFNpd2JMR01HdlBEdXJIK25ZdzhzaVhpRjdrRmNMRitydTYzd0N1N0NMNXRX?=
 =?utf-8?B?eVA1NVpEclZPQjU1WGNuUnFaa1ZDUDYvZ1QzdGFxT3NPSHZ6eGphWTIxUFRU?=
 =?utf-8?B?MGlTR2U1Nm5iQlgwYnk3M3ZaaFhqTkFSd1QyT2oxaHczT1FqcnJyNXBWRkQx?=
 =?utf-8?B?WUhNVjZMK2x0ZS9yODhXWld1WUIwZ0crTlk3SENsRnNXQWgvb1BvRU1WOWNu?=
 =?utf-8?B?NUt0SHh4b1g3YzNuZ3dzM3MrTFdVdDRZb1VuN0xMcFZCc3dQRkp2a0RhK0pW?=
 =?utf-8?B?OUEwckk3c0plZ3lTSmlYYlVHYkVMNkxqdFIvaWwzZGZFd1EyemRxODRTNVg5?=
 =?utf-8?Q?DGnXC97FtEo36Xvvfk4B/G6Tmq45Em7QEHaiY=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8467781a-7adb-4b68-e1d2-08df64c5e508
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:35:22.7163 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0748
Subject: [Buildroot] [PATCH 1/2] package/gstreamer1/gst1-shark: switch to
 meson-package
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch to meson-package to match the other gstreamer1 packages.

Switch download method to wget and use the github() helper to download
source from GitHub, rather than using git. Since the common/ submodule
is only used by autotools, it is no longer needed after switching to
Meson.

Add a patch to drop unnecessary dependency on libxml2 in Meson build.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 ...ssary-dependency-on-libxml2-in-meson.buil.patch | 37 ++++++++++++++++++++++
 package/gstreamer1/gst1-shark/gst1-shark.hash      |  3 +-
 package/gstreamer1/gst1-shark/gst1-shark.mk        | 14 ++++----
 3 files changed, 46 insertions(+), 8 deletions(-)

diff --git a/package/gstreamer1/gst1-shark/0001-Drop-unnecessary-dependency-on-libxml2-in-meson.buil.patch b/package/gstreamer1/gst1-shark/0001-Drop-unnecessary-dependency-on-libxml2-in-meson.buil.patch
new file mode 100644
index 0000000000..7f6cc24729
--- /dev/null
+++ b/package/gstreamer1/gst1-shark/0001-Drop-unnecessary-dependency-on-libxml2-in-meson.buil.patch
@@ -0,0 +1,37 @@
+From 7cf3db599e7682ff9c1c6f318981f4343aa99e27 Mon Sep 17 00:00:00 2001
+From: Fengwei Tan <tfx2001@outlook.com>
+Date: Mon, 28 Dec 2026 16:36:04 +0800
+Subject: [PATCH] Drop unnecessary dependency on libxml2 in meson.build
+
+Upstream: https://github.com/RidgeRun/gst-shark/pull/132
+Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
+---
+ meson.build | 5 ++---
+ 1 file changed, 2 insertions(+), 3 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index d4fd83f..6efb237 100644
+--- a/meson.build
++++ b/meson.build
+@@ -43,16 +43,15 @@ configinc = include_directories('.')
+ glib_dep      = dependency('glib-2.0',           version : '>=2.44.0', required : true)
+ gst_dep       = dependency('gstreamer-1.0',      version : '>=1.8.1', required : true)
+ gst_base_dep  = dependency('gstreamer-base-1.0', version : '>=1.0.0', required : true)
+-xmllib_dep    = dependency('libxml-2.0',         version : '>=1.0.0', required : true)
+ gio_dep       = dependency('gio-2.0',            version : '>=1.0.0', required : true)
+ gst_check_dep = dependency('gstreamer-check-1.0',version : '>=1.0.5', required : false)
+ gvc_dep       = dependency('libgvc',             version : '>=2.38', required : get_option('enable-plotting'))
+ 
+ ## Dependencies
+ # Define gst shark lib main dependencies
+-gst_shark_deps = [glib_dep, xmllib_dep, gst_dep, gio_dep, gvc_dep]
++gst_shark_deps = [glib_dep, gst_dep, gio_dep, gvc_dep]
+ # Define gst shark tracer main dependencies
+-gst_shark_tracers_deps = [glib_dep, xmllib_dep, gst_dep, gvc_dep]
++gst_shark_tracers_deps = [glib_dep, gst_dep, gvc_dep]
+ # Define test main dependencies
+ test_gst_shark_deps = [gst_base_dep, gst_check_dep, gst_dep, glib_dep]
+ 
+-- 
+2.98.0
+
diff --git a/package/gstreamer1/gst1-shark/gst1-shark.hash b/package/gstreamer1/gst1-shark/gst1-shark.hash
index 509d3444ad..ed3eff4132 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.hash
+++ b/package/gstreamer1/gst1-shark/gst1-shark.hash
@@ -1,4 +1,5 @@
-sha256  28817276848dcff7dcbf5ecd78a0b69f34d3dfcd08a07f5244d9405729f76b94  gst1-shark-v0.8.1-git4.tar.gz
+# Locally computed
+sha256  d6fdfca8523412a30ce1a942ddabcbaede440623b69c9bb480a1006f4a28a112  gst1-shark-0.8.1.tar.gz
 
 # Hashes for license files:
 sha256  6d191b8f1fa03cabced18b8e48fddbf960a19f965bed8491e76ed62238f92f0b  COPYING
diff --git a/package/gstreamer1/gst1-shark/gst1-shark.mk b/package/gstreamer1/gst1-shark/gst1-shark.mk
index a059d41cb8..16ceeb016b 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.mk
+++ b/package/gstreamer1/gst1-shark/gst1-shark.mk
@@ -4,16 +4,16 @@
 #
 ################################################################################
 
-GST1_SHARK_VERSION = v0.8.1
-GST1_SHARK_SITE =  https://github.com/RidgeRun/gst-shark.git
-GST1_SHARK_SITE_METHOD = git
-GST1_SHARK_GIT_SUBMODULES = YES
+GST1_SHARK_VERSION = 0.8.1
+GST1_SHARK_SITE = $(call github,RidgeRun,gst-shark,v$(GST1_SHARK_VERSION))
 
 GST1_SHARK_LICENSE = LGPL-2.1+
 GST1_SHARK_LICENSE_FILES = COPYING
 
-GST1_SHARK_AUTORECONF = YES
 GST1_SHARK_DEPENDENCIES = host-pkgconf gstreamer1 gst1-plugins-base
-GST1_SHARK_CONF_OPTS = --disable-graphviz
+GST1_SHARK_CONF_OPTS = \
+	-Denable-plotting=disabled \
+	-Denable-docs=false \
+	-Denable-tests=false
 
-$(eval $(autotools-package))
+$(eval $(meson-package))

-- 
2.98.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
