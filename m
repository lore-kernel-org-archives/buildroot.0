Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FD7606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I1II409G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5022340B61;
	Sun, 13 Dec 2026 21:37:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aLtTjxWj5vuM; Sun, 13 Dec 2026 21:37:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8108E40B45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197843;
	b=FxjU6JLKP/vMWS6yZ+isApQ5NsCZsbHgqfzdy4xB5oZKwZ3u016p84w0FYMzXSvbxP+/
	 zmuL53asyXjmYcd6eptn3gQ8XSnAT9+bX1Tv16yqcrpu4gV5IqEufDnQcbvmzIO8GWJ8G
	 HX7ou27H3QlxsCV0E62fCFZcbh7CIQ7EuFa8HQ/sm6Rq4xWkKRMGI1XTduU8LCOkuRShj
	 RDr4OEMI9gEm+kltzsoVmp3czB5cBP7Hm+2A6Mukh/yNULmxIiKTph7yvoRjzyvTl+FUV
	 OkbcbqflGc1npeXlMamkGCNDra36cIQ4S/c6i5lhiuCCzkggfWwPB3INUeefvoe8aOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8ZYTpqGbQUqOPBWyHTWiyvRvKDa+O6df5HjwUh6XaHs=;
	b=EbO/4VVCtEyCZg02MaUcyYBk/omvEwkQj0d4jRIZIMP5SJYHJ40JbKdLuRAOqF7QMrpm
	 Mi/SHE85C2BdWrm/fXb/1ZuINhDbB7rHBtKCot/xs7q278j3XLjJiTaS6pGJYy6Dr1qbA
	 gi7lrX53+1Mggh+BAmM8olIpC7mmTyyBvECiZSC/XupSYlfrTkptQYdWkngq6Jx5dwspJ
	 ihFdDtHibC53CXNqwI32x0On3jZ5+P5zru4+PLn3D7U3BtjW55TvQVjvjfXXCWr/yrgTA
	 FldcmbCjdNE/x8sRXoCV7Glj3+mCg9nXZZM9kX/wP222ccTeRSymXSgnyI23aeXNS5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197843;
	bh=8ZYTpqGbQUqOPBWyHTWiyvRvKDa+O6df5HjwUh6XaHs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=I1II409GFHcXdY0ohqjz6893kw1Jya0kyGXKhNyU2Zd8eXyxtuh4v5mmcyI9h+rLv
	 fh1FYWNvcqUgsfUpSNa1MhqlUWvOPD16LIDI/t60bpRZgwXBcI/1Wy5o58Th1wniay
	 wfrrTZOhK7aI9nbA32+xlI26e0fVLHs7RZ6Z03OfwRYBas5M1A4lp1r7vxWyjQmnkl
	 XN8zH9hTLq4e50ESYAOYgcqnPKTr5UrfprOdi6ewaaiNY112Fg8FTCHlks8vayZKLO
	 bPxDH89N7FJ/4Gq5mnC7UWqnFC6CWGx3OtA78Hyxfkx2HfBd9TsZFxVITzA+DlbfBV
	 BGJuVCGUeP2tA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8108E40B45;
	Sun, 13 Dec 2026 21:37:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BA62364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:37:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1106740B45
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:37:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qcbqrl7XGKT8 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:37:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F1C640B43
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6F1C640B43
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:37:21 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 821E219F57E;
 Sun, 13 Dec 2026 22:37:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:37:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:37:18 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211171130.3630445-1-james.hilliard1@gmail.com>
References: <20261211171130.3630445-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <da735afe2cbd9ab70bd65324d9128499@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-ipython-pygments-lexers:
 bump to version 1.2.0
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

On 11/12/2026 18:11, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
