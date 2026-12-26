Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B955F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eMW0CKZs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KHLyJ0KZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9137680AB2;
	Sat, 26 Dec 2026 12:42:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qgU4HfzJYnHM; Sat, 26 Dec 2026 12:42:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A15F780B89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798288965;
	b=k5RwyFXDpbOANHSlrf8vdKIDUElayqtCIesxj6Y1nVdFDXyyNUm18ytPi0ecaRtijbzH
	 1BVyIthzNQP7cH+HsY9TEKgVqskt2HEcLrghT6vIGnt8ZwC8meBuV7hPziKTNvucifqnS
	 e1S5RJ796SLMUWgZx8vAqm3PwruE+TGcmgSmgAJW8olTnGYGVFx7Pa2wHHjgSjiK4itxd
	 jsReWgxVqNKm8uTFERpVw0TQDcak2FOVC2PmBEALhSLXxA0ef0MNqRHzh+d7J/eNoSvIZ
	 uT9TVv6hpuTKYniutfQTLyk+utAVCPDAX6ebeCdaxsDN81Qqqexg4yL7RI2K3t6WSPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798288965;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-Change-ID:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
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
	bh=lzM39hIwN874gz4xBRBK65FWSPAqTIOOsTcN7JNNB44=;
	b=jNiBpQTIFdNJZD4CF9EjgeMvtxOZN5X0cfILH+8zT3mOCTGyKjG3/wcsLWq4zrg86/tC
	 ZMGSiq9gXQ8qDTIKThboi7257x/YBNtl2jXcujVRG3qUWTk5yW5Wju/++ESDraI62szm3
	 7i8zS5s2oRmpvDBLczYsJCnzAL3eJ0xof7GLdq5miAwq8+XfwfLvRAYuX1BeQnb5759p2
	 xGyd4wpeXN7Z0OINHf96Xus2dNRCevIzAmI7KLls1YC080NsDZ1IiVUPBkx+dGY6NepY6
	 vNyqaUaVOjXeCtVnRYK0kAXs2NHSTrn5ukSQiXquLaG4h+yc8UFW3tHikYCfXW6VuIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KHLyJ0KZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798288965;
	bh=lzM39hIwN874gz4xBRBK65FWSPAqTIOOsTcN7JNNB44=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eMW0CKZsv3jQiGl2f8qA1iaElgRsz2VaGckMUP9ERLTRBXcVBQbqfdvvFY+AZ5RdA
	 6fqQ15j6lzYUh05s6omNUBh117PceGBeJFeLaAnhv1e/8YssFvNm9C547muotq2vjD
	 zwJeJNUJQ46ztZrlr0hSrfRH97oEzf5DIEl8AoiNYrkTJOG5galBSwr/aKyCtaLV6Z
	 bR846VBa+hUX/5ATh1CsnIUT63/o9TEWtJiKky45/d+4ffec2wFhKyUVW/a33nZqJC
	 aumDMq2tmDOMF5qkHy1W23rti1ny4oPpAYGLfNHbJqXEtQB2A3NdnVgnnYnihJdexo
	 Y8cDhAUxwhttw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A15F780B89;
	Sat, 26 Dec 2026 12:42:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D50E422B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:42:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA98480AD0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:42:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJMRycHNzhw3 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:42:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B345C80AB2
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::2;
 helo=sy5pr01cu010.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=KHLyJ0KZ
Received: from SY5PR01CU010.outbound.protection.outlook.com
 (mail-australiaeastazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B345C80AB2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nn7mhO2lGM7yMPvbSi96WONyEC1sk2h27Pz6GxME8Gg=;
 b=KHLyJ0KZ1suauLAIz2aWkPPGH7JPDw0aylvAdds6+wAu5JoLomxFjqNk+zUo//Nhah8b4Qvxoz9pNuB4zCoTc9wHQY0C+0bAB9t+0Bpv0tW9p5cbQBbyindfItWjJPgngsdQchbu86GNGIKAH6o27G4MNmvGWhdV2B+tA/NigRqB9Zbogbk9cCUbF8MnbJ0aR/1BNYvw1R+gLlFDeN6lSwV/LL53I5WDnQEhWQ+YbNZybCITxF8HOJBtnpCELJGSW2it+QYl0TP1MNTuOYcA0uQV6I5zOVN+AzaQYohjPFa+Ce+D6AFuWjWXfGqb8RX6e5R0tsy3i+J5cNXhDst/FQ==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SYYP300MB698734.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:404::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 12:42:35 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 12:42:35 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fengwei Tan <tfx2001@outlook.com>
Date: Sat, 26 Dec 2026 20:42:00 +0800
Message-ID: <SY8P300MB00410AE45C0FACDCE563ABFEB524A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
X-Change-ID: 20261226-gstreamer-developer-a56c5d199f86
X-ClientProxiedBy: TP0P295CA0006.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::6)
 To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261226-gstreamer-developer-v2-1-1cb647ab940f@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SYYP300MB698734:EE_
X-MS-Office365-Filtering-Correlation-Id: 5869190e-64a8-43bb-8944-08df634db71f
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|6090799003|19110799012|8060799015|261223233016899003|5062599005|5072599009|8022599003|23021999003|15080799012|22091999003|24121999003|24021099003|41001999006|25010399006|260925184616899003|10035399007|4302099013|3412199025|440099028|26104999009|3071699003|26121999007|1602099012|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?QmE1N0hBQXIybnBwMTg2aDM2d0w4clVlZWU0Zk9JSEx4NlovYlRoNGk0d28y?=
 =?utf-8?B?eDA1MDJDeUEvSG1ORC81a1NvYTdUd0JJOG5XUHcxTlpnd2duRlEvN2xiWFN5?=
 =?utf-8?B?WGNYMmFEMFpMOWJCWXBST0l6amI1SE5lYVU2WmhndVBzNFV6akovZlNZVzQv?=
 =?utf-8?B?UGVaRE8rVGpVc0tnUThLeFVrUExpYTIvYVkya3VUT2VTREdFR3AxZnI2eEg0?=
 =?utf-8?B?TkJNNCtEeDRkQkVtTnJQOU42U01zN2xkVi84Q2hNWVhZeWphNFFFR2tCNU9v?=
 =?utf-8?B?dHB3djhRWG1ZcjVMdUlHcDV3MUhTWlhqV1czbWNxNlpMOVNOamZwNjk1MmFN?=
 =?utf-8?B?bGVBNkV2aWUzejZJMkJ4dTRnKzZ1ZCtaNWpWOVBXZDk3Q2JhVkNWNkVKM2hv?=
 =?utf-8?B?NHZKQnlCbkRtc2lLUlRMZ3VTM1dpS0JUdURVN0FzN0s4QURaaFM1TWFOTGZL?=
 =?utf-8?B?K1lyNXZ6a0lJZjRqL1gwRWpSTEVkdFBCT1Y1eEQvckJ1dmQyVmxMek1TY3VR?=
 =?utf-8?B?Z25ZTk1kMXdaY3VRdkFjMXJjQzZYRndrN2d4dUtnaDd5cHJDcmZISlZhaE0w?=
 =?utf-8?B?VHBUditIMWJCeEorV3Q4RERwSUs4TEJjZEdxblp1UThIM1J1VjdkcnA1R0Fl?=
 =?utf-8?B?bXdVaGNobnlIa1BmYU10aVZYalk5clBsV3JuZkpRbStDQUtBbFE3ZlFONmtB?=
 =?utf-8?B?NUlYcm15aWVsU0NQeXVONGczdkJBLzh5ei9tby9ZTVpNOUtSNWN1djI5SXVp?=
 =?utf-8?B?UXNlSkN1V1NtbU53aWRQTFA0TFdZUGtHVVdPUEtNN0FudFdGdlk5MVptaFRw?=
 =?utf-8?B?c1VVRzhIME1GT0MvOXJoVEV0ZlRScjhpM1d6Zml6cEp6cDBGeWJFZTNZdTJG?=
 =?utf-8?B?R0RocVNGNjFSUG5kK2dMRTBZV2FQSkgrTlB3WUd5WEw0RllYejRkTEIrZG5Q?=
 =?utf-8?B?NklRdWkzL3hTL1N0VXBVN3VFM0o2dWxQbDVvaVVaUWMxR1BvQkNxSmFVYUtt?=
 =?utf-8?B?biswU1A2eUdSZDZKbTZIUDN5bzY1djJOWVlnUmlkUGVrcENrRWZwTjlEUnlX?=
 =?utf-8?B?L0ZEc2RDMjhTbm9QNmtRNDdUT2RxbElMWHdRZm92cTRtODI5S2w4ZHNsdlpz?=
 =?utf-8?B?U3ZBc2dlQUlWZG5DdUxnbktveEYydGVMbGMxV1FCYTNJeVA3L0dWRkI3Z2dF?=
 =?utf-8?B?SVVWaGNsbXRnVDhnL1RlSWM1R08wZUF2MFo1VjlIOU9RaS81R1Z4MExqR0Nt?=
 =?utf-8?B?RnoxOFh6OGRZeUV2alBUQkg3NDVYVVdiUGoxV1JrZTJ0WDhEbnBaVjVzZnhs?=
 =?utf-8?B?ZEliNzhDV1Jzemc1ci9JYWRvTlo3UWc4MGZXSVJuNC9xdlNEdVo4cU40MXoz?=
 =?utf-8?B?NWZGSEVnR1hwd2k4eUU1NWNNMkR5MUlkcUJoWlFiWGZaK0REYVEwZnA4dGpG?=
 =?utf-8?B?SUhwZFBlNGQ0QVYyd1V2NTIvZFVwcHBQNGpvTXB5ekNIQWE4ZDVvc001bmNO?=
 =?utf-8?B?ZmNmQ2lrN1dHWjRBKys3UmdPblpkdnN0aWIzZTEyVm1uWkoxRVVGcGJmdnlV?=
 =?utf-8?Q?pLcXBl+LyUzLCXViyUvm5cm1QWCaM36hhuO2cVLtFywS4U?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2NjaXQvMDhpd0swdVRrWTZkYWhxb0Jkazl1ay9mQkRFRWVqNHVVaWlVd3pp?=
 =?utf-8?B?Y2F0aUQwMUxwdDNmMjlFYTc4aWdkTHRBVEZiSmg5NnNTWE0xYUVQYWlqWDFR?=
 =?utf-8?B?TG9SeTduUWRsN20wNlU4Z0wwOHAvemhDRXdaQ0t0THFTSlRHZDYwa1piK0tx?=
 =?utf-8?B?QjNOWVl1dTUzc3B3MTVUWmxpSDhqcC9GQ0ZQazA0WkZBUVVNdWlWWFFJL1JO?=
 =?utf-8?B?Y1hXTndJOUphYVA5ckphbFdXVFNqU0VvbHVva1NtNXh1Y0hFZUVVaFBlTGJV?=
 =?utf-8?B?cmNXclBUZkhTeVFlb256dGd5SzlsbVpHSjJaKzdzZy9KdGVZTDZLeTh0Vk4v?=
 =?utf-8?B?UWNzL2N1THVFTU9PK1ozaGk3d2hnbkpwYnFtU0toSUhFUGVMdGlGd2loZTB5?=
 =?utf-8?B?bEFNNDFLY2twL2FNMjBFWEk3UzE3RlBXU1NEVG9DVlJpUnFVT29ReVhlUW9k?=
 =?utf-8?B?eFBHREk4NTJGc3BVRE5VcVNsZWd3Q052MGNncm5hZ2V0d2Vhcm9jNHlrUldo?=
 =?utf-8?B?YnNkRkp1NXVFZ3FBN0I1c29BS2RlUTYyZkdyTE5PNkdndVVWbC9DRXdZRnlH?=
 =?utf-8?B?THlhMDhlTnBSUzNNQVR3bHUzR2c5djNnM0Vmb0NjRzdBVFBvdUtHQkNUcVZW?=
 =?utf-8?B?Y25OVzd2VjVtd1NHSlRTQ2Z2clBvdzVNUm10d2xHTTlnYXA3bEo2ajFaRTVG?=
 =?utf-8?B?OFpmSXpoeEdNTU9meHovOUlDMmhNbHpTd1ZvTUkrYTFWV1NCdlVjUFNCVm1P?=
 =?utf-8?B?TG9HVGpMbXE4eEZmUlp1Uzh5MW1UeXgrV1N5RVd5amN0WFp1M29SNkN6SWNB?=
 =?utf-8?B?VHR4MTRoaXI1SnA3Ty9JTE5GdGhzeWV2bHp4TmV0TmVua1pyVzhXS1NORXBV?=
 =?utf-8?B?dHZNNk1nZ29nL3cvdHFPSzBpVWVIOVFpY3lwZzdiNU9kVXhqQ2E4Ynh0OWg0?=
 =?utf-8?B?UE9CVTZ1QS9QTXRNMk5JcW8xa1AzVU56VmJVRi9LMkQvd251T3liRXBNZzgr?=
 =?utf-8?B?aEppdklBZzVMUllSd0Z6b0JyYy9QRXFraHBUZUJTQjUzZVJxTSt0eEZETVZn?=
 =?utf-8?B?OG83WHdKRlBOb0lEVTlpdmdVS1B5YTZqbEFEbHJnbnBEMEhYM0k4N05ycUtu?=
 =?utf-8?B?NDRzYTljMkdwZlFwYnljQ29hU2RxWUswN2czdW1KR0JkWExMR2Rjek9iNjFv?=
 =?utf-8?B?SmsrcmJuMW1UOHYwSTRBMkhSUHo3blVuYysxZlZ6UnlqWmZ3dE5PM0pMY2h6?=
 =?utf-8?B?RXlzcnF1ZGJQbld1YXdoR2lKNDkySGIydlNhWWxROUhNVEl3Q3luaEpUQUhW?=
 =?utf-8?B?VmcwRDBpTUZoZDh4V1RMSDliR0p6ZWVJOFNMYVNyeFEyMHFDeFlLSjVIMXYv?=
 =?utf-8?B?aXpOVk5tS3dqeHY1dXdrY1VIUXFBbUIrZEEwYXdMb2VkK0RtaHk1K3NUZVJL?=
 =?utf-8?B?SkpIVUVNZWNldjhxN0tPNG1YSWk5bzFCWmREM2JUMnhBT0hVU21LYUthOEYx?=
 =?utf-8?B?cmRrWEZHaWd1eld6cmNPS1liZndNWHlpbmZNMXE5aVJKZWhmbnRJbFBzQk0z?=
 =?utf-8?B?UkFIMVFoR1VRTCtKaTdrbEFLOWg1clBCZDZlaDhSYVR1YlRGSU9CZVNGblpk?=
 =?utf-8?B?bVdYMTZLK1dLYTJyWjVEVC9QOFB6emNLalFlK3NmUTBDVUZobEtycFRmQ3lv?=
 =?utf-8?B?Nm9laTE0aUxqYm52d3NOV1gwWTh3M0QyK1c3aU1EQ3h1TDViRXY3akJ3TVJB?=
 =?utf-8?B?bnN0L1Q5KzIxMmxjbUpBd1ZYZ2lFY2g5b2NCdW41T2h5anNlN0FjdmdSVEcx?=
 =?utf-8?Q?/mdPnadnJ0ddx0CC7p7wxM11rFNU9SP2UTRH0=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5869190e-64a8-43bb-8944-08df634db71f
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 12:42:35.1962 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SYYP300MB698734
Subject: [Buildroot] [PATCH v2] DEVELOPERS: add Fengwei Tan for gstreamer1
 packages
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I am willing to help maintain the gstreamer1 package family.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
Changes in v2:
- Cover all packages under package/gstreamer1/ (suggested by Thomas)
- Link to v1: https://patch.msgid.link/MEUP300MB004551B2B72E7CFDBCA5E8FBB524A@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
---
 DEVELOPERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index b9e4653053..943c8e8ffd 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1155,6 +1155,7 @@ F:	package/python-pymodbus/
 
 N:	Fengwei Tan <tfx2001@outlook.com>
 F:	package/btop/
+F:	package/gstreamer1/
 F:	support/testing/tests/core/test_flat_stacksize.py
 
 N:	Fiona Klute <fiona.klute@gmx.de>

---
base-commit: 6d225c6c7c6e5c1c9766853829beafcbc7693776
change-id: 20261226-gstreamer-developer-a56c5d199f86

Best regards,
--  
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
