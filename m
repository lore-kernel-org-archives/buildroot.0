Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEF2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZNvux2NM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FYo+a0Lk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2D8160644;
	Sat, 26 Dec 2026 15:46:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Pcn2OfbN-CX; Sat, 26 Dec 2026 15:46:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4727D605F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300007;
	b=anx4keZY+Mb1UtHwXrZ8w9jBHeX10wG1exclvdyspJkHKBshSXVHFkhE3QWLkqZCF6/m
	 ynvPYVJJni1k+vFoYZHQFx+B09v615PfsKFIAnH0TdDtsQsrIeogQg9T8K3o0qDNWacS8
	 YREEAYuco4kglYH32+mBpjRBCxeDMa5swEypHzCjV4KX9LqIojQbSK/dIReI3BVI7AZeX
	 E+qbWya0sFOA90u3GcSHZct/gEoAdvrajAbUqYPNKEH4cwJfL/oG+glLHGBe0oKcEXrPO
	 HW+zj2kFqUCKUmOo7u1i6WT2vRYEC/drNloagpMQlx8xsoAbe6L5NQuhMLxL6qpIaAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Tx/bvDF1sXv791zaVJI/rp61yWUzxymeaGl08DvUAHE=;
	b=EXOVQesbjwSDVNUow5H6O46uw0V11aeDjv6kwD0wb28dacCOmrs+Q+c6no53kJjBcOaC
	 TZ00k60LbUg9FoB/UrmMhr/JOnDOuXfb2e5mDbcWjfzRBaz69q3kHdUpUvfhxZ0BxF6Wk
	 99qOMxg7DY/zRyoDLPBNifb8zUZg4VsVRI03D3vlsus6vSEg963cYBR8c0oNF3/syaC2Q
	 1lpiI+CAVaBOT7dHixCe3yKk8fBnUhEms302uO6DoPkac5Jm/QYf1f+wpWIOUjzv/v8Ad
	 IIl7DPiZkmcdAEmNKqb2Xv4nR7gFwm21AkRpBoZp4bkS4GrGrbCl6Z9LpyBlTZ9PyMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300007;
	bh=Tx/bvDF1sXv791zaVJI/rp61yWUzxymeaGl08DvUAHE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZNvux2NMG9ROj9vHLiC8um6/rqXHMJGoJ8KnkzKOwSdu4Q6v7p9tCjwGQNypBDZNP
	 JRlAOwld/CTZAXSLvKLY+6yii84dSIu3Q+0wVDYRxOjwoAxqXtBv4Ef9cVQJ13+aKo
	 Z64g/FFtph8NLr+iAh83ThBpYRBW6thQM/tJFTMO6RCunzvY92Y9+YG7TMplSl6aUd
	 0yI1pjJWu3TWXWUDbQnWFetjVzo05OwrtylJ6dYzFTsKTFTHjc+Yi59fykQ3rGFJEm
	 UT261UrGVH/zy43RuzSdIheD2Dw0PWNtZ9rxhXfSMDmM4cO1ayLoZRB/dmPbp7x9Qb
	 lycuypEq6vutg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4727D605F3;
	Sat, 26 Dec 2026 15:46:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C6B4C75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ACA53400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74LXoYNRcwQC for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CA75040082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=FYo+a0Lk
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA75040082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyix8DJlct6mhTykxIa5n; Sat, 26 Dec 2026 16:46:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300002; bh=ghdqBUhQ+MtfIyy60nFrPTmo6tJFK6C0Wtf/AARHGFw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=FYo+a0LkMElc3EC528jf1zgHQrDE82RAU40EIkCxBukkZgvhtKkJ563WrXMtfxZiR
 1y0qo1w2h+pCbKIMysR8vYk0G/4vGmkfzGhAWRwKz67y2zaGjXc5DBIdRsB6qz8/AN
 BqFGHDEaJTKikgOm4RqyD1CIHPd1Xr0sLhMJNoucH5vihidIfXM9xsdnfFAXVKSgrf
 OBduHUuiCsUCAYWFPDEAMTDAwXupfsb2qy4Peq0CyY0xh1wfPJAJi4R8FRQD2z8SSg
 d3RAc3Y9ruQOWJH4WflL3ZSpmPMU+UGY/y+N5i16lNyHwfQIfK1mY7N50ku/9a2Hsl
 G4e0v3jfPvGtg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: bernd@kuhls.net
Cc: buildroot@buildroot.org, troglobit@gmail.com
In-Reply-To: <20261119075948.672535-1-bernd@kuhls.net>
References: <20261119075948.672535-1-bernd@kuhls.net>
Date: Sat, 26 Dec 2026 16:46:42 +0100
Message-ID: <179830000246.3125045.12226810062546825977@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCl7GYYNzYVUpyZtETWM+sSpSOPAg6G0Ju05LrHprXRu852p08iP0Uox+vUzJYlD+KMPPP2hewDVX1L3d+h4aU0itbDFSl2I9S8esPgsnPPibu4gGbCR
 mpr4l6WUgkrcwgAcxD7J5xk+JL92rdHmdjIp0pCzlcjNZ07jbobPL1LWdE4zSWJyfDk3V+HDhPYpf4BUvV+Uevv1y8ENHu2V2yL2gFqxmo9qUZeHawMLdX0D
 4z7Nub01rTTHigZU7hxfvM8W3cqu3psA+BB/tO8d7LbY1FPtIXKJojzVeJBDebfF
Subject: Re: [Buildroot] [PATCH 1/1] package/nftables: does not need wchar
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> +comment "nftables needs a toolchain w/ headers >= 3.12"

I tried docker-engine with x86-64 uClibc, NPTL, wchar off and nftables
JSON on. Before the patch Kconfig warned about unmet dependencies.
nftables was selected but libnftnl was missing. With the patch both
libnftnl and jansson are selected and the warning is gone.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
