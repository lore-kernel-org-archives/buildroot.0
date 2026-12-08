Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80981606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 18:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cEKhWLq9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 53D4460668;
	Tue,  8 Dec 2026 18:44:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gtyuki5GUzGj; Tue,  8 Dec 2026 18:44:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5C70606EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796755490;
	b=ABJMZA0dPTccDi1nxrusz1qwmtFODIvVkTp7cVyjgoJiFkRvwlwGBlJyXEtQuaGyd7+X
	 bi+yn62d89LFD//aP3GSWYYfGu0ypg9d6cWcje0tM0x90/gsfsvMBUN/XN4w0r4oPVeKm
	 e+a1dHkl+OpgqJUg0IsNXcjrRBTE56jaRkuNNL4OhGVZpkPz7mML8BIbcUg8c7bMrF7tE
	 E3b2r0Kq9jTJUP3Ur42r8uNg6qKjv84u9FMJsFZQTAM79JQ+KeB5BsrYenvXnhnyAT6zM
	 r6i1UqQx9frrgJpcyHtRAc9zb6CFTrt3y/X37HcMMWzq9A01XAWZ7UySi1Qxa59rwNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796755490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=e+znGEph7nUVtVuv4gLug+D0y6AnTGcK+JuJ38Kk5pA=;
	b=deFr+jrVJW7RMi9eiQ1wVu8zjusBZojf69HZTwFk+7zMN0JtHbr/BDhxonHxOaEKAACm
	 iDcK9eF1ngeWA49uG4od58rqbR5rPLd+Uke9xSGMtWaE89U5SvxZhNJ9Q9Qv7p7XaS2U9
	 U2PUt1KRiLW4AVoC/CxQcB4gTOWxLuN5qQ8+0ZgAfwLIlH+A2pCAcMl/mHIX5Y2QdxFYD
	 AJ4yAtQ4g5U10of9ASnwCbQMXhBF5XHBWsHL1xBwkWYCmL41e1Kvek22vEfkQSeuNAfFT
	 Gb0O0Ujj5ND1MN1Yja+YPII3tcl4RLZdJbLW/mhCTrmhyD75tsFQOeWZLpVdUCAzY+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796755490;
	bh=e+znGEph7nUVtVuv4gLug+D0y6AnTGcK+JuJ38Kk5pA=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=cEKhWLq97vx87cGGYJWoT+hTx4YvQCbl30ikzSBz/xntcP6eX3LF6GYOtfzXhE3iu
	 OeXMPvWOeOZAtLHE4+nvPaxRPxzAvY1uXDNR69Fgx86SDMEO2Ld7TfKYGXTp382eI/
	 c6I/QBPfAT2yCHowndib4TxG0Dso4Dg+TbKSZlDmR06mHcsTKdsMsyOygKbMKOenxg
	 VH4rWXXxSlzkkCZdUSyfF0FoiBdt5iOQZqLcrkXCVVQlNsadXQ6GPgIAFHqOjqf2WH
	 jq+ox1jhy5R8mTEsFh8VjOdgwiYlM3OvbSAvWRjHi+bJM673Tz9TXUUIH3d+uiUv2D
	 9YuWFuLWrpj7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5C70606EA;
	Tue,  8 Dec 2026 18:44:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AE6025C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 18:44:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C895402DE
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 18:44:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZqrkyOgMdmwO for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 18:44:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4ABB44007E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c405::5;
 helo=typpr03cu001.outbound.protection.outlook.com;
 envelope-from=gustavo.nihei@espressif.com; receiver=<UNKNOWN> 
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c405::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4ABB44007E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 18:44:46 +0000 (UTC)
Received: from TYZPR04MB5414.apcprd04.prod.outlook.com (2603:1096:400:12e::8)
 by TYNPR04MB9692.apcprd04.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 18:44:40 +0000
Received: from TYZPR04MB5414.apcprd04.prod.outlook.com
 ([fe80::c052:bef0:8b61:313b]) by TYZPR04MB5414.apcprd04.prod.outlook.com
 ([fe80::c052:bef0:8b61:313b%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:44:40 +0000
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 15:44:29 -0300
Message-ID: <20261208184430.2071251-1-gustavo.nihei@espressif.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260928150149.963781-1-gustavo.nihei@espressif.com>
References: <20260928150149.963781-1-gustavo.nihei@espressif.com>
X-ClientProxiedBy: CPYP284CA0051.BRAP284.PROD.OUTLOOK.COM
 (2603:10d6:103:81::20) To TYZPR04MB5414.apcprd04.prod.outlook.com
 (2603:1096:400:12e::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR04MB5414:EE_|TYNPR04MB9692:EE_
X-MS-PublicTrafficType: Email
client-request-id: bf74b303-0252-492c-b3f4-f51311f4e983
request-id: 6a1a1018-e1d7-40dd-2e0c-08df555b50f7
X-MS-Office365-Filtering-Correlation-Id: 6a1a1018-e1d7-40dd-2e0c-08df555b50f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|10070799003|22082099003|18002099003|261102123227099003|56012099006|10067099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|5023799004|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: BSL04kl99Y02E9dkf5+8cjRn+jG2L0rVwI8v+m0J0O9fK/YE6/w8zvaUXOT0UgExHC17eQU7DuYqMwzCi3ViMyUpDwO0wKa9WBkqk/v/LD2jBqH07Et0FSyzc76XhEPEFmwO3wq/2ZpSiY7wxjVDVNVA/FsyQTB0BaCqQWBuCOBgulD3xIl54vzJOLxRfF+KrcsShplLYZDO/lWymuEwQf9rnvt9Vz6QaA2zjir2VPhx6uE8ogBUTKSzgBo+sF/Nl0cjWRGoKSz5QGh1+IqzX+teO4R2W8EU9ZBfw0Fuk3l2ifryOv12BQarlANp7ROWp++mbIvMGZKqlwACr+tidlnRygZmXIaokgEbwfT0q63dnzb409fm1G67UUppnPB2p14bniDIxqax+DPjXNImzO0ooh72TxsCoioS4mqJwgpeanrF8tuUC09cQ9OgIqo9XtReZaIZrTjw7nj0BLSoMpc1eV9Bk0Yy4XIZJlS1adwOLky1ZEQoPMUQskQR8OYeRcnEGkvJXsHwV7zNtxU8/enQrUMoTSoP9FoLM2W7K9CiVeF2HpY5AL/kk+r0M46hJBrF2MxDzAnhEIUWVEE+D2TxzNKWGk1mp1jHKupggXCjrjf7Pe47Oo6aExyx42wC4XoyR1lXnDLF615zqqu2C3OKuVDu1CN2jY1gocrgd4c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(10070799003)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZisKBl3gVYNoXaXSVQY03AfTpRHigMDpNiemVgGvBZjLOUkVPc8pD3SniJ2F?=
 =?us-ascii?Q?FoDoSfG0PBxAdtwLhk/8Jiq37SRoIhAVty5HRrfqaiAN7KDA4Fud3QNi9ECv?=
 =?us-ascii?Q?ZYInXDq3tBHHaLx7ImjbzyxwPRmAoPO65qCp8otS2EWmeSl5hXpxxsQf9y8A?=
 =?us-ascii?Q?F/b0MqPiYA0MrrRZQrH+OLeuKK/aWn0tHLMWm4+Bs+UOFeUZxc4RnRgwlLhH?=
 =?us-ascii?Q?VugzZfeFMyhuyK8wdf6/1nYBlMh6JjYIZCOzpTTrKm4yLeS0pgmtUCk4Nh4g?=
 =?us-ascii?Q?VjAv4lJkuEJYTN3RQFJaCPObbfF4ynlQZlc+zNooRx4CQY7Ua0P5DlQ5xyKV?=
 =?us-ascii?Q?D6DJvYL1//uy/oOaPVZpNwe5B3qVOiESOqHYERn45ZfUWk7aRNd2PwXKEySo?=
 =?us-ascii?Q?4STDcLL1mscIDVygLXY6H7Om1MwmuB0BVydn8ECthw7OSTEGLSktQOgqbFGa?=
 =?us-ascii?Q?9qAhkAnvd4rcjf1R36pDgKklM20bLn+xfsrcnpUJvj/pEvZfnHnO/qidRGiE?=
 =?us-ascii?Q?tCgoFEEb/604f1io9hh4+K8/wEshy0NgyNmOeoK44WIpuXZH+oRz+qeTzARh?=
 =?us-ascii?Q?c/b02GV4t/TiBCOOgahfysXBsX3HipFvPMmiY6dytribSpJn0w6/3fykB57t?=
 =?us-ascii?Q?NiHaNcDf44PvEHV/wFgcIqibvnsOzWgB6ubvmNL5JEeRWoSvlP7voB7EdZ7S?=
 =?us-ascii?Q?KIkLrwPBk9V3Zbm0HPani62cdUq9nPbmD6f1k5odPNe+AdGM9Xum88eOG8lG?=
 =?us-ascii?Q?4cnqmsJz82a3vZ54LR+Nh8/QlZ6KgoM59WTckygjnhnkLfXhM0hNPuOZ6dOC?=
 =?us-ascii?Q?QtEcqX2omUbGG/sDJOjMGGfs0SYCgWw6H5RLhiZKWfkT7f6iHW6gKJVQc9vn?=
 =?us-ascii?Q?qFGeePD2g7+kqyzWkw3ybtqrf1dHPXbeYBy+h3o4IQtWss5JFU6nTPZUrfYW?=
 =?us-ascii?Q?4mbQNGjlg9LYgZ3Eb1LE4maRJFiiAzJMR70A2qlGG11e/laNxHyWNJQFHD/K?=
 =?us-ascii?Q?rje4e9n6ZC7EJgNFf0avl0+5zWU9PuI3cDmE0bTW3FmMQsMUNiVJSHIHjbjA?=
 =?us-ascii?Q?2g8qrzuT0amib1AwD0j1kUgD3vyRs3LKZhMPZFmM7cNBH9WWk5MjeXOGIOnK?=
 =?us-ascii?Q?2DEolROb6zJxowPRw2CxuU45XkZ08iX4QQE5dSxWNFtOLPTgM6Dc8U+JfMYa?=
 =?us-ascii?Q?bvxREmRUUqvjx2y6RTQx4v4bjxIATQejw1el/1MiUCo8R9RAvzQx45rxRYYt?=
 =?us-ascii?Q?5aM/zDZNvgqo+mrQVS3mA9w1kQ8pMUuzI/hLwVXd1UEoQozPZRL07/3vCnTB?=
 =?us-ascii?Q?My8zJ2U8RH4b3SPf27IomquAMmnC27qeX0JcUEsNJtYtx5IhS1F4rrvNSCjw?=
 =?us-ascii?Q?6YpBG9f0ZQBvJ0SASLf8R0rBPOFIJ9KbxjF0qfkzdjpD2gpqTgQ9o6pr1iZ/?=
 =?us-ascii?Q?Y92u03s8g553bRtavwIWILi1B6eJXq3yk2j4+JIqs08vX7V9W3rV6uiCoV8w?=
 =?us-ascii?Q?8zYgU6GQs3S8HQdXPOIhya7LV5HzVOtznfH7c9wCQJjXuMag4G9XzA/6oHtG?=
 =?us-ascii?Q?ik7rJ5HnJqcPNRtWF3UBfjg1FXDh9G4f9ASVAJMWvf5dVtP3LLcZKJogZDmQ?=
 =?us-ascii?Q?ACSZ59bUEUrwX11gVYTgDLpXEigLuZ0Qnn1Sc8284qIYvfOY6bdT2l6qvr4z?=
 =?us-ascii?Q?w6dqwCz9bgBwcvkay/RH7HyP69vWAB6BTl/0H5aeRbIOnXLlGL4xq+cBqxk6?=
 =?us-ascii?Q?t7B802ts8armygscx8GDbUWOwrbkAWWWAvBiU2u09HqcXwak2RwuNHhfwut1?=
X-MS-Exchange-AntiSpam-MessageData-1: rh/h7thni+Jis1AFEm/4bs8YhH51+gfCFX8=
X-OriginatorOrg: espressif.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a1a1018-e1d7-40dd-2e0c-08df555b50f7
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB5414.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:44:40.0657 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5faf27fd-3557-4294-9545-8ea74a409f39
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2sI+uTJmIl+0ZJ/79SL2efdEEDTW5RAp8Vta2RlLqPIF+xXqxubJBAl1ynu8lX67YyLnVfHvLASG82SyIjm2KCCUwHXL0JHEnsvOiKR7LKs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR04MB9692
Subject: [Buildroot] [PATCH v2] toolchain: install only the selected
 multilib dynamic loader
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Gustavo Henrique Nihei via buildroot <buildroot@buildroot.org>
Reply-To: Gustavo Henrique Nihei <gustavo.nihei@espressif.com>
Cc: Julien Olivain <ju.o@free.fr>,
 Gustavo Henrique Nihei <gustavo.nihei@espressif.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Arnout Vandecappelle <arnout@mind.be>, Romain Naour <romain.naour@gmail.com>,
 Anton Maklakov <anton@espressif.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multilib external toolchains (such as those built with crosstool-NG)
often place the dynamic loaders for all supported ABIs together in
sysroot/lib while keeping each variant's libraries under its own
ARCH_LIB_DIR (for example lib64, lib32/ilp32f, or usr/lib64).

copy_toolchain_sysroot currently mishandles these sysroots in both
directions:

- When ARCH_LIB_DIR is not lib and contains no ld*.so.*, the fallback
  copies every ld*.so.* from sysroot/lib with "cp", dereferencing
  symlinks into regular files. Foreign-ABI loaders end up in staging/lib
  as duplicate or wrong-architecture ELF binaries, and symlinked loaders
  pointing into a multilib directory such as ../usr/lib64/libc.so are
  duplicated instead of sharing staging's libc.so.
- When ARCH_LIB_DIR is lib (for example the i386 -m32 multilib of an
  x86_64/i386 musl toolchain, or default lp64d in a RV64/RV32 multilib
  toolchain), rsync copies every ld*.so.* from sysroot/lib verbatim.
  Foreign symlinks pointing to uncopied multilib directories (such as
  ../usr/lib64/libc.so) become dangling in staging and cause
  copy_toolchain_lib_root to abort with an empty LIBPATH, while foreign
  regular-file loaders are installed into target/lib (and target/usr/lib
  for merged-usr SDKs imported into split-usr targets).

Query the active variant's dynamic loader path from the compiler driver
(via -###) when shared libraries are enabled and pass it to a dedicated
copy_toolchain_ldso helper after all library imports finish. Keep and
install only that loader (and uClibc-ng's .so.1 companion when GCC
requests ld*uClibc*.so.0) in staging/lib, resolving symlinks within the
toolchain sysroot, retargeting them through simplify_symlink, and
pruning foreign or dangling ld*.so.* entries from both staging/lib and
staging/usr/lib.

Reported-by: Anton Maklakov <anton@espressif.com>
Signed-off-by: Gustavo Henrique Nihei <gustavo.nihei@espressif.com>
---
Changes v1 -> v2:
  - Extract copy_toolchain_ldso, install_toolchain_ldso_entry, and
    resolve_sysroot_symlink helpers driven by the active variant's
    dynamic loader path from the compiler driver (-###) when
    BR2_STATIC_LIBS is unset, instead of scanning all
    sysroot/lib/ld*.so.*. This fixes multilib sysroots with regular-file
    foreign loaders (such as glibc >= 2.34 or dereferenced musl
    tarballs), prefers ARCH_LIB_DIR before dirname(ARCH_LDSO) and /lib,
    and prunes both staging/lib and staging/usr/lib after all library
    imports complete.
  - Resolve symlink chains confined within ARCH_SYSROOT_DIR and
    SYSROOT_DIR, preserve versioned target filenames (such as
    ld-2.31.so) alongside their loader symlink for
    STRIP_FIND_SPECIAL_LIBS_CMD, and use simplify_symlink + "find -H" so
    BR2_ROOTFS_MERGED_USR=y works.
  - Preserve uClibc-ng's .so.1 companion (and synthesize .so.0 -> .so.1
    when only .so.1 is present in sysroot), and fail fast if the dynamic
    loader cannot be detected or installed on a shared build.

Link: https://patchwork.buildroot.org/project/buildroot/patch/20260928150149.963781-1-gustavo.nihei@espressif.com/
Link: https://lists.buildroot.org/pipermail/buildroot/2018-June/589607.html
Backport to: 2025.02.x

Reproducer using crosstool-NG sample x86_64-multilib-linux-musl
(sysroot/lib contains ld-musl-i386.so.1 -> ../usr/lib/libc.so and
ld-musl-x86_64.so.1 -> ../usr/lib64/libc.so):

1. BR2_x86_64=y (ARCH_LIB_DIR=lib64):
   - Unpatched master fails check-bin-arch during
     toolchain-external-custom install because "cp" dereferences the
     32-bit ld-musl-i386.so.1 into staging/lib and copies both 32-bit
     and 64-bit loaders into target/lib:
     ERROR: architecture for "/lib/ld-musl-i386.so.1" is "Intel 80386",
     should be "Advanced Micro Devices X86-64"
   - With v2: target/usr/lib/libc.so is installed once,
     target/lib/ld-musl-x86_64.so.1 points to ../usr/lib/libc.so
     (../../usr/lib/libc.so with BR2_ROOTFS_MERGED_USR=y), and
     ld-musl-i386.so.1 is not installed.

2. BR2_i386=y with BR2_TARGET_OPTIMIZATION="-m32" (ARCH_LIB_DIR=lib):
   - Unpatched master copies ld-musl-x86_64.so.1 -> ../usr/lib64/libc.so
     verbatim via rsync into staging/lib; usr/lib64 is not copied, so
     copy_toolchain_lib_root aborts with:
     LIBPATH empty after trying to resolve symlink
     .../sysroot/lib/ld-musl-x86_64.so.1, please report a bug.
   - With v2: ld-musl-x86_64.so.1 is pruned, target/usr/lib/libc.so is
     installed once, and target/lib/ld-musl-i386.so.1 points to
     ../usr/lib/libc.so (../../usr/lib/libc.so with
     BR2_ROOTFS_MERGED_USR=y).

 toolchain/helpers.mk                          | 144 +++++++++++++++++-
 .../pkg-toolchain-external.mk                 |  18 ++-
 2 files changed, 157 insertions(+), 5 deletions(-)

diff --git a/toolchain/helpers.mk b/toolchain/helpers.mk
index 21c710d0fb..0d1bfb3dcc 100644
--- a/toolchain/helpers.mk
+++ b/toolchain/helpers.mk
@@ -34,6 +34,111 @@ copy_toolchain_lib_root = \
 		done; \
 	done
 
+#
+# Install a single dynamic loader entry into $(STAGING_DIR)/lib if it is
+# not already present there. Regular files are copied directly; symlinks
+# are retargeted to $(STAGING_DIR)'s flattened /lib or /usr/lib layout.
+#
+# $1: main sysroot directory of the toolchain
+# $2: arch specific sysroot directory of the toolchain
+# $3: arch library subdirectory (e.g. lib, lib32, lib64)
+# $4: candidate directory in sysroot (e.g. /lib64 or /lib)
+# $5: loader filename (e.g. ld-musl-x86_64.so.1)
+#
+install_toolchain_ldso_entry = \
+	( \
+		main_sysroot="$(strip $1)" ; \
+		arch_sysroot="$(strip $2)" ; \
+		arch_lib_dir="$(strip $3)" ; \
+		ldso_dir="$(strip $4)" ; \
+		ldso="$(strip $5)" ; \
+		dest="$(STAGING_DIR)/lib/$${ldso}" ; \
+		[ -e "$${dest}" ] && exit 0 ; \
+		rm -f "$${dest}" ; \
+		src="" ; \
+		for dir in "/$${arch_lib_dir}" "$${ldso_dir}" "/lib"; do \
+			cand="$${arch_sysroot}$${dir}/$${ldso}" ; \
+			if [ -e "$${cand}" ] || [ -L "$${cand}" ]; then \
+				src="$${cand}" ; \
+				break ; \
+			fi ; \
+		done ; \
+		[ -n "$${src}" ] || exit 0 ; \
+		if [ ! -L "$${src}" ]; then \
+			if [ -f "$${src}" ]; then \
+				cp -f "$${src}" "$${dest}" || exit 1 ; \
+			fi ; \
+			exit 0 ; \
+		fi ; \
+		target="$(call resolve_sysroot_symlink,$${main_sysroot},$${arch_sysroot},$${src})" ; \
+		[ -z "$${target}" ] && exit 0 ; \
+		tname="$$(basename "$${target}")" ; \
+		if [ -e "$(STAGING_DIR)/usr/lib/$${tname}" ]; then \
+			staging_target="$(STAGING_DIR)/usr/lib/$${tname}" ; \
+		else \
+			if [ ! -e "$(STAGING_DIR)/lib/$${tname}" ]; then \
+				rm -f "$(STAGING_DIR)/lib/$${tname}" ; \
+				cp -f "$${target}" "$(STAGING_DIR)/lib/$${tname}" || exit 1 ; \
+			fi ; \
+			staging_target="$(STAGING_DIR)/lib/$${tname}" ; \
+		fi ; \
+		if [ ! -e "$${dest}" ]; then \
+			ln -sf "$${staging_target}" "$${dest}" ; \
+			$(call simplify_symlink,$${dest},$(STAGING_DIR)) ; \
+		fi ; \
+	)
+
+#
+# Install the dynamic loader for the selected multilib variant into
+# $(STAGING_DIR)/lib and prune any foreign or dangling ld*.so.* entries
+# copied from a shared sysroot/lib or merged sysroot/usr/lib.
+#
+# $1: main sysroot directory of the toolchain
+# $2: arch specific sysroot directory of the toolchain
+# $3: arch library subdirectory (e.g. lib, lib32, lib64)
+# $4: dynamic loader path from the compiler driver, or empty for static builds
+#
+copy_toolchain_ldso = \
+	( \
+		main_sysroot="$(strip $1)" ; \
+		arch_sysroot="$(strip $2)" ; \
+		arch_lib_dir="$(strip $3)" ; \
+		ldso_path="$(strip $4)" ; \
+		if [ -z "$${ldso_path}" ]; then \
+			find -H "$(STAGING_DIR)/lib" -maxdepth 1 -name 'ld*.so.*' \
+				-type l -xtype l -delete ; \
+			if [ ! "$(STAGING_DIR)/lib" -ef "$(STAGING_DIR)/usr/lib" ]; then \
+				find -H "$(STAGING_DIR)/usr/lib" -maxdepth 1 -name 'ld*.so.*' \
+					-type l -xtype l -delete ; \
+			fi ; \
+			exit 0 ; \
+		fi ; \
+		ldso_dir="$$(dirname "$${ldso_path}")" ; \
+		ldso_name="$$(basename "$${ldso_path}")" ; \
+		if [ ! "$(STAGING_DIR)/lib" -ef "$(STAGING_DIR)/usr/lib" ]; then \
+			find -H "$(STAGING_DIR)/usr/lib" -maxdepth 1 -name 'ld*.so.*' -delete ; \
+		fi ; \
+		case "$${ldso_name}" in \
+		ld*uClibc*.so.0) \
+			find -H "$(STAGING_DIR)/lib" -maxdepth 1 -name 'ld*.so.*' \
+				! -name "$${ldso_name}" ! -name "$${ldso_name%.0}.1" -delete ; \
+			$(call install_toolchain_ldso_entry,$${main_sysroot},$${arch_sysroot},$${arch_lib_dir},$${ldso_dir},$${ldso_name%.0}.1) || exit 1 ; \
+			$(call install_toolchain_ldso_entry,$${main_sysroot},$${arch_sysroot},$${arch_lib_dir},$${ldso_dir},$${ldso_name}) || exit 1 ; \
+			if [ ! -e "$(STAGING_DIR)/lib/$${ldso_name}" ] && \
+			   [ -e "$(STAGING_DIR)/lib/$${ldso_name%.0}.1" ]; then \
+				ln -sf "$${ldso_name%.0}.1" "$(STAGING_DIR)/lib/$${ldso_name}" ; \
+			fi ;; \
+		*) \
+			find -H "$(STAGING_DIR)/lib" -maxdepth 1 -name 'ld*.so.*' \
+				! -name "$${ldso_name}" -delete ; \
+			$(call install_toolchain_ldso_entry,$${main_sysroot},$${arch_sysroot},$${arch_lib_dir},$${ldso_dir},$${ldso_name}) || exit 1 ;; \
+		esac ; \
+		if [ ! -e "$(STAGING_DIR)/lib/$${ldso_name}" ]; then \
+			echo "Unable to install dynamic loader $${ldso_path} to staging." >&2 ; \
+			exit 1 ; \
+		fi ; \
+	)
+
 #
 # Copy the full external toolchain sysroot directory to the staging
 # dir. The operation of this function is rendered a little bit
@@ -69,7 +174,9 @@ copy_toolchain_lib_root = \
 # It is possible that ARCH_LIB_DIR does not contain the dynamic loader
 # (ld*.so or similar) because it (or the main symlink to it) normally
 # resides in /lib while ARCH_LIB_DIR may be something else (e.g. lib64,
-# lib/<tuple>, ...). Therefore, copy the dynamic loader separately.
+# lib/<tuple>, ...). Conversely, multilib sysroots may store loaders for
+# several ABIs together in /lib. Use ARCH_LDSO (from the compiler driver)
+# to keep and install only the loader for the selected multilib variant.
 #
 # Then, if the selected architecture variant is not the default one
 # (i.e, if SYSROOT_DIR != ARCH_SYSROOT_DIR), then we :
@@ -107,12 +214,14 @@ copy_toolchain_lib_root = \
 # $5: support lib directories (for toolchains storing libgcc_s,
 #     libstdc++ and other gcc support libraries outside of the
 #     sysroot)
+# $6: dynamic loader path for the selected variant, or empty
 copy_toolchain_sysroot = \
 	SYSROOT_DIR="$(strip $1)"; \
 	ARCH_SYSROOT_DIR="$(strip $2)"; \
 	ARCH_SUBDIR="$(strip $3)"; \
 	ARCH_LIB_DIR="$(strip $4)" ; \
 	SUPPORT_LIB_DIR="$(strip $5)" ; \
+	ARCH_LDSO="$(strip $6)" ; \
 	for i in etc $${ARCH_LIB_DIR} sbin usr usr/$${ARCH_LIB_DIR} usr/sbin; do \
 		if [ ! -d $${ARCH_SYSROOT_DIR}/$$i ] ; then \
 			continue ; \
@@ -144,9 +253,6 @@ copy_toolchain_sysroot = \
 			$(call simplify_symlink,$$i,$(STAGING_DIR)) ; \
 		done ; \
 	fi ; \
-	if [[ ! $$(find $(STAGING_DIR)/lib -name 'ld*.so.*' -print -quit) ]]; then \
-		find $${ARCH_SYSROOT_DIR}/lib -name 'ld*.so.*' -print0 | xargs -0 -I % cp % $(STAGING_DIR)/lib/; \
-	fi ; \
 	if [ `readlink -f $${SYSROOT_DIR}` != `readlink -f $${ARCH_SYSROOT_DIR}` ] ; then \
 		if [ ! -d $${ARCH_SYSROOT_DIR}/usr/include ] ; then \
 			cp -a $${SYSROOT_DIR}/usr/include $(STAGING_DIR)/usr ; \
@@ -159,6 +265,7 @@ copy_toolchain_sysroot = \
 	if test -n "$${SUPPORT_LIB_DIR}" ; then \
 		cp -a $${SUPPORT_LIB_DIR}/* $(STAGING_DIR)/lib/ ; \
 	fi ; \
+	$(call copy_toolchain_ldso,$${SYSROOT_DIR},$${ARCH_SYSROOT_DIR},$${ARCH_LIB_DIR},$${ARCH_LDSO}) || exit 1 ; \
 	find $(STAGING_DIR) -type d -print0 | xargs -0 chmod 755
 
 #
@@ -558,3 +665,32 @@ define simplify_symlink
 	ln -sf "$${DOTS}$${REL_DEST}" "$${FULL_SRC}" ; \
 )
 endef
+
+# Resolve a symlink chain within the toolchain sysroot without escaping to
+# the host filesystem. Absolute link targets are interpreted relative to
+# the variant sysroot ($2); relative targets may also point into the main
+# sysroot ($1). Prints the resolved regular file path, or nothing if invalid.
+#
+# $1: main sysroot directory
+# $2: arch specific sysroot directory
+# $3: symlink path
+resolve_sysroot_symlink = \
+	$$( \
+		main_root="$$(readlink -f "$(strip $1)")" ; \
+		arch_root="$$(readlink -f "$(strip $2)")" ; \
+		path="$(strip $3)" ; \
+		hops=0 ; \
+		while [ -L "$${path}" ] && [ $${hops} -lt 16 ]; do \
+			hops=$$((hops + 1)) ; \
+			link="$$(readlink "$${path}")" ; \
+			case "$${link}" in \
+			/*) path="$${arch_root}$${link}" ;; \
+			*)  path="$$(dirname "$${path}")/$${link}" ;; \
+			esac ; \
+		done ; \
+		path="$$(readlink -m "$${path}")" ; \
+		case "$${path}" in \
+		"$${arch_root}"/*|"$${main_root}"/*) \
+			[ -f "$${path}" ] && printf '%s\n' "$${path}" ;; \
+		esac ; \
+	)
diff --git a/toolchain/toolchain-external/pkg-toolchain-external.mk b/toolchain/toolchain-external/pkg-toolchain-external.mk
index 270cf814ed..b612d319eb 100644
--- a/toolchain/toolchain-external/pkg-toolchain-external.mk
+++ b/toolchain/toolchain-external/pkg-toolchain-external.mk
@@ -370,6 +370,13 @@ define toolchain_find_libc_a
 $$(readlink -f $$(LANG=C $(1) -print-file-name=libc.a))
 endef
 
+# Returns the dynamic loader path passed by the compiler driver to the linker,
+# or empty if none (e.g. -static).
+define toolchain_find_ldso
+$$(CCACHE_DISABLE=1 LC_ALL=C $(1) -### -x c /dev/null -o /dev/null 2>&1 | \
+	sed -rn -e '/collect2.*[ "]--?dynamic-linker/{s/.*[ "]--?dynamic-linker"?([= ]| +"?)([^ "]+)"?.*/\2/p; q}')
+endef
+
 # Integration of the toolchain into Buildroot: find the main sysroot
 # and the variant-specific sysroot, then copy the needed libraries to
 # the $(TARGET_DIR) and copy the whole sysroot (libraries and headers)
@@ -410,6 +417,10 @@ endef
 #                       considered when searching libraries for copy
 #                       to the target filesystem.
 #
+# ARCH_LDSO:            the dynamic loader path passed by the compiler driver
+#                       for the selected multilib variant, or empty when
+#                       BR2_STATIC_LIBS=y.
+#
 # Please be very careful to check the major toolchain sources:
 # Buildroot, Crosstool-NG, CodeSourcery and Linaro
 # before doing any modification on the below logic.
@@ -450,6 +461,11 @@ define TOOLCHAIN_EXTERNAL_INSTALL_SYSROOT_LIBS
 	$(Q)SYSROOT_DIR="$(call toolchain_find_sysroot,$(TOOLCHAIN_EXTERNAL_CC))" ; \
 	ARCH_SYSROOT_DIR="$(call toolchain_find_sysroot,$(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS))" ; \
 	ARCH_LIB_DIR="$(call toolchain_find_libdir,$(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS))" ; \
+	ARCH_LDSO="$(if $(BR2_STATIC_LIBS),,$(call toolchain_find_ldso,$(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS)))" ; \
+	if [ -z "$(BR2_STATIC_LIBS)" ] && [ -z "$${ARCH_LDSO}" ] ; then \
+		echo "Unable to detect the toolchain dynamic loader." >&2 ; \
+		exit 1 ; \
+	fi ; \
 	SUPPORT_LIB_DIR="" ; \
 	if test `find $${ARCH_SYSROOT_DIR} -name 'libstdc++.a' | wc -l` -eq 0 ; then \
 		LIBSTDCPP_A_LOCATION=$$(LANG=C $(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS) -print-file-name=libstdc++.a) ; \
@@ -466,7 +482,7 @@ define TOOLCHAIN_EXTERNAL_INSTALL_SYSROOT_LIBS
 		ARCH_SUBDIR=`echo $${ARCH_SYSROOT_DIR} | sed -r -e "s:^$${SYSROOT_DIR}(.*)/$$:\1:"` ; \
 	fi ; \
 	$(call MESSAGE,"Copying external toolchain sysroot to staging...") ; \
-	$(call copy_toolchain_sysroot,$${SYSROOT_DIR},$${ARCH_SYSROOT_DIR},$${ARCH_SUBDIR},$${ARCH_LIB_DIR},$${SUPPORT_LIB_DIR})
+	$(call copy_toolchain_sysroot,$${SYSROOT_DIR},$${ARCH_SYSROOT_DIR},$${ARCH_SUBDIR},$${ARCH_LIB_DIR},$${SUPPORT_LIB_DIR},$${ARCH_LDSO})
 endef
 
 # Create a symlink from (usr/)$(ARCH_LIB_DIR) to lib.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
