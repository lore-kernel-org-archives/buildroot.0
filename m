Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF518606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AzaVLWo0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VPuIzKrm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE90580DE8;
	Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GP3eyaz_V-sC; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0B3CC80D36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300027;
	b=NIfGSx0y4no1zf3o6QEmArFzUp8BeOBR/+Yhjs9G3to9Ubkr2PJ+eBJN1jyHsc2StfCP
	 FzYg5YshmqW3QYrXmuXqE3Wbyw2maFngLJ2p6bt8/cA5p74+WBjMuAQY1mA1E9arkLgnm
	 v8K9G2PA/z+0BgXQMV2AFP/GJ/IImpawUJmr5aPUCovSxNlSk0gTGsDMHx3xjYhYzr5CP
	 Bcr8ixhuLMuGMFXq+Gyt5IE5m2br4dzms+wwE/tINV/ZJ5qoqafwHJjSECpuFGJ5NZH03
	 DObMJnpoD7Jn7mmQ8iBkaeeYu/N+gYC2K8kpWCRiJt1/o9AIcC54SH2iBwhtvzH2JNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ad90s5W+wNGLKhkzZqYkgm4DoV5UBUYBeFvoNSyzP/0=;
	b=dwmDlXo7mxm3cRnbP09DL8mr4013eu9rDbZOqh0B+nV9OvWFCCOpjZ1s3MEE4N87GVRb
	 Jn+yHIuJ886unqUZJHSDIkxXkSRhTZK91wBpObykpjX7SXzLSNGT9OIiIVaeugj0VsGJ5
	 C+cH78sqtHjcTKltK4tDECV+3YLNJRj9iOMPwn+U7Pu5P4N2mfrpK0nXYW6gcJp7ssxc0
	 N0GLtbyqldrMbfAJQrfFwjJCDqSBpzDFYsEf2r/v+/GGPASPCFmCziysDpvBcobBEwX17
	 KS4AgdYaeU2oZ1R3ErDgEeM7T3pKiJBrxtXSgZoX92jGMnA2WQiqLyTDVUg71XFTbHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300027;
	bh=Ad90s5W+wNGLKhkzZqYkgm4DoV5UBUYBeFvoNSyzP/0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AzaVLWo0uMeZkOt860PhUpvxlrUnXvBPxCoI7jna/b/17LHIATfDpEeC8ojC0aAOy
	 ftN1MsY6KNxO3EfziWL0NjqI4v4hx2dJ7hVuepI3eB5v8TrbbQyvLoprjeAQdSMLIz
	 BkVLlLTH3zDYxMOO0YbzjpKLW8j/Y4+Pz/HPeKgC9I9ii9tmnuLJf+GugIiDTH87wX
	 w1gklHupyuqQqGIDva0R5xrhEVyRK+m0oDxK9hR8Gfa3mgW+osYHlgCkww2nzRRjxe
	 jtoNedUOTDjFBKCLJEaYKqc92BmyIW2JihZtjuALdVpDWZrZYX7DQ2c4NET2ol0/md
	 rI4/OB3Hth2hQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B3CC80D36;
	Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50E2322B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 42734400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tGjUN06L5_Ut for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5F7E340082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VPuIzKrm
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F7E340082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTz6x8DS2ct6mhTz6xIa9y; Sat, 26 Dec 2026 16:47:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300025; bh=AiWxJvVVGbEtHPW7ZHEXmpSSnzSO3U8xuqN4h0JyirQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=VPuIzKrmv8LkFEyEBCxpseYDaR9fRW/uNm9ctxpT/GpA45+Lib7vQ7DEZscjTmFxP
 LpCV7KpchPa5uxnXGCre9IkeIDNmiJwSGaV/QJepcTfTvamDdp8n6GcZZk9+d+bmRB
 QWwwTvY1YKTQVO9mr1MWq4KOm0Igd+kqt7vv1Frji9VlCdv1cdIctQqFN9zy3tc8Is
 pv8SXHH8aSZLSkAlQ9C8rXI/pPDAgkNJygCxXUuWr2yyrBIZu6as6EnYiRVyv0OlMK
 B3SfB7xi9M6eYGF4b5xm603JlzrZ+KLdhw8zqih5Z+vWDPZIN4bfyGgj0RZv8FuZyV
 TKdJ53Twj1bVg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, ju.o@free.fr, thomas.petazzoni@bootlin.com,
 james.hilliard1@gmail.com, fiona.klute@gmx.de
In-Reply-To: <20261119095629.1990220-3-angelo.compagnucci@gmail.com>
References: <20261031143617.445438-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-3-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:47:04 +0100
Message-ID: <179830002491.3125045.3296016397897613766@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE603SscVblYYfcwyh+9V/F+uw1MTCjs/xl23jRHPrbwxL9cOEFMWDY1t6SyPzgms7i+auvNFcYFORpWVhC6jC7YcS7DyrpsfS7ulsxoUIeagDXb8kxq
 rbiFJA0frZoDfSwOVFu0ltSFfic6arWL4xU30P5bV0xwP3vDNM2sWkS7EU+6XnTn/MxzO6Z2pOdDZ+8tjMwU9qthZztr44jYRRwUpMjfmIbG4Y0+EUTwJRbo
 44A1RWJQtQ+Iuo6JQKPKBO2a8A5T0NBsY90bGP0/FopGieT7w0Jz32JVHL1ME3vE1Vh6CDIolItxQU6dz2xOb1J+qBfm2db9GJtbJW1DXR6bwirzCRruu7qn
 17715fCcIi6QQUtHcjt1+Nd0geITbH0VRQS5Y2mDgBpXnVz1a18G96gmOsObR4sikTcU1zTz
Subject: Re: [Buildroot] [PATCH v3 3/6] package/python-pydal: bump to
 version 20261107.0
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

Hi Angelo,

> +PYTHON_PYDAL_VERSION = 20261107.0

I ran the same SQLite test from both extracted source trees. Creating a
table, inserting a row, committing and selecting it back all worked.
That covers the basic DAL path. I haven't exercised other database
adapters.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
