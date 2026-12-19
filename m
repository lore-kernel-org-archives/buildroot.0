Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8240606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 11:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lg5o5Lc+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD5F36066C;
	Sat, 19 Dec 2026 11:18:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZGtHY8A9GmPg; Sat, 19 Dec 2026 11:18:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0A6160622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797679124;
	b=bRUPt1qrlEsTiMtqhZR74+z1TIQA7CC5Znj0l3Zx+DLUdCMQik3rz/bv80sEdevKDXKc
	 ocBMAUSz6VHQY0YAoA4RJ116Qqb8CdAvQQCOjkSXBV0bG10AHuFOX4lR68AyeQqhJCPoB
	 T1d06OXz0grWrmxT1iMdqrLpwyLFKJgRzTiz4aAlNYl2QgllZ1UeK0JLHZCdorRCI5rIA
	 BT38wjCTiGLJfoWY6iwSrJwo5qkeWWqh7wYrVfnLryVndTgl2SpyOaaGT3//9PZNn6rPD
	 FxDFl8SBcuMeXXuriVUiz8Ju6xgwv2UW+Ut7p1aftzxazGifAD9tg1JVzPGsS9rnfRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797679124;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=SO6VdLbK2mVi+YXiUcITgAY6gKp783FcaSzDoGXLI/4=;
	b=rr2OHTs22peO5KIThgYAQVZ+mh3g7dF4wjc/2kaocfSeerT95jkIPd0fmn/RkyId1LfH
	 FtXb+cNPvr/WpnFW2IjfLZpVCoUcwq+tIKKcw2zOYlwVC93lMBHGAKo6qPO8KNjNLzL0o
	 uWEq+31WRyBSO6dzACwXuzLWmAHKxcKAgD+2AXqkUj5bT4yEIj4yor0+72EsESP5oi0EE
	 mrw/tLPIJtfZxhuPMOsrV+Symu81hczK9AQb2rm+9AEq9Jiwc1+ffbqJ05dzySUi1W72E
	 8xX42fK1YlWUeA2X6Ngvet6YzWptT4F+ygYQ4GuEsHHFm5R98IeC4N63YrxJbFnf0nQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797679124;
	bh=SO6VdLbK2mVi+YXiUcITgAY6gKp783FcaSzDoGXLI/4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Lg5o5Lc+LCi8rqbGCHTEZRRGPY8UrRlLinTGIOXsChJ+VZqm6OC9jImX9HCpEFfZD
	 Z/mkIfn0PQBN89+bfLbD6Pl2J4I2Gk+TD+Ku6TYcnR1etpATn9a2eNoSdE04B9oFcF
	 Nzh4Aoqy9vJ8JEGrjFh6h61ugjOaewCzMW+xFER914RH3zluF+AWuVkHW7416lLV6A
	 jQDSjkhGuAhYQtmX712VN+O/aFdfQYB8Ra3SqR5mqZaarpcBuNzkmeFf+llnxlAEAQ
	 vLg0P2F2uzfKTFwSyWZcshOjc1BzgO97YCqdIbnHmgQ4ym4JjR00tYx4KkRN6igSBq
	 COskH3n/Zut5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0A6160622;
	Sat, 19 Dec 2026 11:18:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E1D0E2A8
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:18:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C85ED40BFE
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:18:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1N3YPUaY65Ph for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 11:18:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71D4240BC1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71D4240BC1
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:18:37 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 1158820039F;
 Sat, 19 Dec 2026 12:18:31 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 12:18:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 12:18:31 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>, Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261214165037.819616-1-peter@korsgaard.com>
References: <20261214165037.819616-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <78cda73ca6b04baab3fa354c24fa1900@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/{glibc,
 localedef}: security bump to version 2.44-101-g30ff431b19
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 17:50, Peter Korsgaard wrote:
> Fixes the following security vulnerabilities:
> 
> CVE-2026-124024: IBM1390/IBM1399 encoders may read past input
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0031
> 
> CVE-2026-121757: CP949 decoder may read past input
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0029
> 
> CVE-2026-146838: Potential buffer overflow in wcrtomb and wcsrtombs 
> with the
> CP1255 charset
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0036
> 
> CVE-2026-136270: Privilege escalation in AT_SECURE programs using
> OUTPUT_CHARSET environment variable
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0033
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
