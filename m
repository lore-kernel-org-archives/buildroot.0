Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC21606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZHQKg9rq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CZ8e78D2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B895460B0C;
	Tue, 22 Dec 2026 18:55:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w7nSN2M5Bz1a; Tue, 22 Dec 2026 18:55:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8856C60ADC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965701;
	b=PjMTqs1KNrlCQxm23jxEDRi/KbjWUWufNZrUdln7rkBAJSTmWR1tjw0vOvlrJMl5mKD7
	 DapZKSlteYfNPx4mRXHCVuGtfm/9tu/tTIGrBrGUxBGJv6nq0/dr2WN6K5WA0a8tbz2rU
	 iWqXiEZQk9HviSA4Cb8axAMvvS/shmqQ/EldvjDdsVqxWTFWERMasfnJrfIdPf3Pcw1PR
	 FUET/Efg4ZUPKYj/klrqN/bnk6oneTK/VqBlafs1+Q03oOitiDUcc7XPsrR658jJMxmhq
	 we4CN27KofIOBpVgv1thDuqtJlY9bm4rYyuWoQO+hbYDs45d01UDHEcZRfbmODp9RQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965701;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8gQEDUJ+ULyFJYcqpPbnHgyfoktDYHTNYfjuM0TlFcM=;
	b=ThNIjGQpuNs24u4DSlrB7dyfhPhtdSqKcDOsfKEBS8co1OfLHLOB1wLVR8Acw9++xqVj
	 9XoF1BZBL1oRMIofIf6kAoyWSvrWHxKwdZ+pwNIHRY/fz1q20rLQuCKckFEAYYNTnJoSZ
	 IxTFUuiKUjmVqpnUONlFqTzZGrAbbsI03yN9jIUNLLVU6Jr3aCATJtMoeByo/zJzj7HWQ
	 feE6QYQAYXXxh+byqDFQ+ALhfIRyHO4p+s+2W+vaqJWZ74L4mp8B+zwLrPgqRXZOF3Ya2
	 +zJlgpOe3TNm7NwYqrc4UN3RJm4s77u8xKyk17Up4EkUeZPVRg+C2nGsbB24dKAwf7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965701;
	bh=8gQEDUJ+ULyFJYcqpPbnHgyfoktDYHTNYfjuM0TlFcM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZHQKg9rqyfybPCU+mSW5pCvPUvLQlbYB+KEvELPGU+ZnLJMDmqEPWg16ScOZFI0Eq
	 dQ3Oug0s7FzMnYNyvZxxbW1zvgu1B9m4uDenMDt+02wcapEg/6+2Wv5b5EwC6qlgZc
	 NoasY05jaislxzYonCRz2LM1v0Ua2IfyrNQEao0OLApvkkkarWjbs0V+kX2LZotcoT
	 NhOJxHflK9xFXa4MCfUylxy88pCp9XxPAxTNUPTeCUEmVs094pl+Rjg90fmc8xhy9/
	 PITPe6FWI9lltFg/nqaHhqEpLKNk9jle0GpZx1i37I3f9OlhYtD0SGo+TOJY4DfuiN
	 +H+5/TXlGY2gA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8856C60ADC;
	Tue, 22 Dec 2026 18:55:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 35015352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26AF440511
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2IDhpgb3qduG for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC6FE4050C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CZ8e78D2
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BC6FE4050C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50gxQncLW4Wdg50gxeVxU; Tue, 22 Dec 2026 19:54:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965694; bh=MQI01WriEJTPOQFWE6dILmvavDHKjOtiSVBfJvVb/WY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CZ8e78D2nGHQnxpDJ3t0Zc029aOt9vgv3lhDYWlA1VwjPjJeHYbdut3q2qKT968m/
 Ciis3KzpdpRrCqcuZ+8JybnvPdmMfT7ivUmNwEJXPXGyHTqHFR1m/8e5fILGyYLX0X
 Ri1t0uDa6WEPJfF64dSnTcTN9/3QR552R6rwZWvIqHHoRF/hi/KWe7pjRCt9Q4DqdU
 OJalP6xT6x7JBmzWh6zss+3ubbu9V1yLwYyzjhPAVqlLWzj6zdF1EeSCwSLBq2n0Gg
 L65NyW5D69oJ/lzmlsFRufM913lQMa4F8iGstyOAx0kaIg7ba/WkK3729AVZAeM/Qo
 7RbSkR/ATManQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: elmehdi.younes@smile.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:53 +0100
Message-ID: <179796563160.3605261.6330479641199665693@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260316082455.1392636-2-elmehdi.younes@smile.fr>
References: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
 <20260316082455.1392636-2-elmehdi.younes@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD1HrvTkzwt5EdbPzc2PhpiG8aFAp7ZprI96z7tiCVCUey6vPHWzZVYIoxcchMgYddzdshWThmWVIi17WAKidgVlHw5MgaXfBiM/UVbIw1TGMNJDL19N
 /xIr0NELLUbyqkujtNkUklckgPwHLNsHKNFmlfjo04f4tIQi6Fo6B5olD2Kq+qJUpudvrI57gnifvX3/t3FlDTUxeEZkcXrMV/9mNLidtFJ7vLEH2agiY/CQ
 sxqY/kmgk98nRfVM+p5D8C5PZvgtXZ0bq7X7KxVoQRE=
Subject: Re: [Buildroot] [PATCH v3 2/6] package/rust-bin: add Rust sources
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi El Mehdi,

> +HOST_RUST_BIN_SOURCE_TARBALL = rustc-$(RUST_BIN_VERSION)-src.tar.xz

I rebased the source hash to Rust 1.100.1 for master. The new archive is
about 251 MiB and gets downloaded even with kernel Rust support
disabled. Could you make the source download conditional on a consumer
needing it?

> +HOST_RUST_BIN_POST_EXTRACT_HOOKS += HOST_RUST_BIN_EXTRACT_SRC_LIBRARY

I verified that core/src/lib.rs appeared under host/src/rust/library.
Please move the copy into a host install hook. An install-only rerun
should be able to restore the sources without extracting the archive
again.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
