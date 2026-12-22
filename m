Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77D1606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C8rV8XJD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0780180E25;
	Tue, 22 Dec 2026 23:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Kir8RAs5BBk; Tue, 22 Dec 2026 23:55:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 480C980E5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797983757;
	b=bxcRA9tSWDBAyk5MsessDpY0CvPs80TBjbFZpoSY8DZD25YrvPxgtAHkyrIZgaWZvnFx
	 9VgaaeW2wP2XtcxjCjfmzs8+dOTpj8rlxay+AqcYnfLnBZy0/EbM7x5OcV9lP1IRB3N4m
	 W8WEAZeNWnxZsTaWnz1eTzo6y2Cc/txQiHkgifgyQJdXKmT56K5FqkrbILlmDKffa9W0R
	 Ge2GghraAguPL4FFEn33YKxfpHocs1cP2mDpmN40ctxs2j9TD047TkKeplvo/REAA/VGe
	 k86Sb62daYl+XKpg1X2mv3uI1Hv1sxikNvbuYewylA414CRCuEoS4STWiPWHGOnKssA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JfQWyKWTlIca+DxRlom+n2GVWzMC8pSX+NKO1OckJKs=;
	b=rhJpZVuVl+WXCejy7DwR6afh3VWjhhQ4RiggIeR90pzYrzOfJeGSt7AB8tFIzEXazF3U
	 akgARA1frqpFM28FH2gvUUIjOh2dxAHGrfOK5GQZWvkkbXbNO61GWonxGd/x9J1pfrHjP
	 zhet9jeh+/kT/YsGrNcRP3OsNpwBxN0+1JmCRiP+gwBN42l3MkTqOb8tE4M0DFOiAb6iR
	 vD3ccewXEMxoHQIrrGnXzvAfx0/NheK5OTktD5AQWqkoDcYXzUob/Ka7VwbnDbts4muXB
	 h3bvueZTJQc6peXRIrmnPDANd1eR/XzzSAlFDBELzR36zrMfRdmEMC1U6FG/pDnGWLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797983757;
	bh=JfQWyKWTlIca+DxRlom+n2GVWzMC8pSX+NKO1OckJKs=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C8rV8XJDjLvW7/ObC+y9uGkd4O1k0aLoMPJbA5vrS1EWwY2U1OnZ6fG3sjlXA6Dzk
	 v4tP0OwykPkv7h8sIcJ8Au0BdvPK++FVwi4O0QJhs1Q7yKqcBpOUjc5r/oAXvx8Jjb
	 UZ56w8R+HvobAbBJv6I0Zq1JTlLuUJuFS2VmEeKFxyu6ELQbXs6DvCYepWJiJ0YGJC
	 Qb6mOMRTeMTaNl6/1ThbD16EuPe5wK/8YOqKxaTo1PBjNDoVewa9b38y6d/T8Y6zs/
	 /CwEPJvCeEv+vCOwYgEFNaYjt81XXDTxESnUV1+CnowLrb5+4Z2QSuO5Ch2l4ByIy1
	 pmtfSHYK8oV8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 480C980E5C;
	Tue, 22 Dec 2026 23:55:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0177F352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E788280BE5
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rmUR0Y20XszQ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8565E80BCD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8565E80BCD
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:52 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A66BF2C855A8;
 Wed, 23 Dec 2026 00:55:49 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Titouan Christophe <titouan.christophe@mind.be>
Date: Wed, 23 Dec 2026 00:55:29 +0100
Message-ID: <20261222235534.478811-3-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222085310.215703-1-giulio.benetti@benettiengineering.com>
References: <20261222085310.215703-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-avro: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 09:53, Giulio Benetti wrote:
> avro lists wheel in the build-system requirements of its
> pyproject.toml, so the build fails when nothing else has installed
> host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Add a patch, submitted upstream, that drops wheel from these
> requirements, as setuptools >= 70.1 doesn't need it.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/81ddc01402edb6b986f4ce038a4aaec9be86b0b6
>
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
