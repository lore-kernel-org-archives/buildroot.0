Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2D6606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oL5fRUtq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YLr24pDA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36334406DB;
	Sat, 26 Dec 2026 15:47:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id heqxc-_Wy2J0; Sat, 26 Dec 2026 15:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5A20D4065D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300030;
	b=duUPIU3BPSmx8qROIaEUDlSN1ElZnY3huxeBTjulkrWPaNPwP+o/EIoeiTuuwE7sGPDc
	 /1h388GdHV6QjxWQkWHP+bdjHFjn48vKEWd1J63DH1+3SOvrImk9Sqn0TTaQyJvjwwzYi
	 8T8glNNW5Y6zgAh05wnayiRELRBX9W3eZ13RJiiuCTmuAZliaBRieDWoPgo+PTbWPzhzy
	 tyiz0e5e7DkbNljdcQviFaTZgkF+BfvUbL4xcf7AXp1wBqA4d7pRvafsII91l5yrcSOLL
	 kDZKqNVGaUhowUZK+pwrUccjq5Dg7JFtx4j44LRzNPBmYQE9+0A3EZhWdQa7Olo7uEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yg9tZRiCoDwXd7O04NTAF4usoVRuIxgJXcAu+oR6rzs=;
	b=PKX2f/xgMb52dg3+0J1JosMow1qhtd3/fTHgyDis1EM+qChYqWr+yHvVzUiVVQjj1k0m
	 VyLJ76fZq/wD+LNj6pHFptzCyFDdmEG86kcwvNNtXzD1WAmuApbIjdnC8jbcerfaTBm8z
	 QSvofl1/ZP8f91ZPnhszpxlNoaAcH4ilG4GTagvVkhEWFXE5K2H5u/1XGgSOEYSkjNG2n
	 Y3Ce84iEVGUhrVFXyA3TgAu2swcXKKJIaWTf0GNHZtcmfboFVDfsNyGSWUADwFEZtl9Qi
	 7JFwHubaUIHYk5+EkheCtUNs9VqfrWYpks43z5J2190C35tO41W39o3MsnYPzdAsrHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YLr24pDA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300030;
	bh=yg9tZRiCoDwXd7O04NTAF4usoVRuIxgJXcAu+oR6rzs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oL5fRUtqjE5YcNsHOFYpVIW/9xjQVYVcToNF84IAeoMB+sNhqziRPifZQOUpOFkkw
	 jAsDKXkmVLICtR3MiY7+8YJbx+Tgg7nJsKZrxPwT5lCHV3+yw9NJtPTgsQnjDv88zC
	 8P4LGwgg0rY6xXphNisy5S3WrsAVXMDc5kDY5tANfBttqSexhNe883KOXL+Y91sAd6
	 kP983p5y60P7PfukgrwwTEojQswO9bDBnlLQhbVrZiXQU1VQzxWC8vKWA1jGkQ2Bcd
	 cCOmtWYdNcf95Lrqp3Wqe6c/iwEpmg1UIEl0e2sWWEfWe27TG6guxLjAw944HAkxlO
	 9InJno2CcMygA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A20D4065D;
	Sat, 26 Dec 2026 15:47:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E55122B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0025A4065D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0eR-4xG_TU5F for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 227D840631
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YLr24pDA
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 227D840631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTz6x8DS2ct6mhTz7xIaAC; Sat, 26 Dec 2026 16:47:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300025; bh=RC/MvS54Ou51SzJFAHYF5LR9TqZ/OXyFRzTnUdXGspg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YLr24pDA/Roe6OkH+fE3K8wZPudPhbM3OcTj0ypmW8GZYEWkeU9KuPvkaGUuxoWYY
 9XP4J3dmC3ee/wo7Jc5+4dcVoo44Jq98aJ7VUUFlMy2bkXIo8jYTkawEItix7CKPfJ
 oQuC9tr2KBdb3JYCkUA8z8ESqjFaZYNttNEoeMgpnHZQEDgro5oMXs7xG0Cj94ZREV
 +UeO7M6SXg6gLqJ+cqn7GnQpmjNdq8b4XC38im39mZmtpz0dOryvtbQ6ZdkyPaIIDP
 q0AE7QSkzWFY/TPqc7WzCPutXaiQB99NVbblUQWKjJ7AEFYYiwO/Dr1tL552GsZVOF
 4g5CAJHd6/1KQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, ju.o@free.fr, thomas.petazzoni@bootlin.com,
 james.hilliard1@gmail.com, fiona.klute@gmx.de
In-Reply-To: <20261119095629.1990220-4-angelo.compagnucci@gmail.com>
References: <20261031143617.445438-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-4-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:47:05 +0100
Message-ID: <179830002571.3125045.2479838407587758679@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE603SscVblYYfcwyh+9V/F+uw1MTCjs/xl23jRHPrbwxL9cOEFMWDY1t6SyPzgms7i+auvNFcYFORpWVhC6jC7YcS7DyrpsfS7ulsxoUIeagDXb8kxq
 rbiFJA0frZoDfSwOVFu0ltSFfic6arWL4xU30P5bV0xwP3vDNM2sWkS7EU+6XnTn/MxzO6Z2pOdDZ+8tjMwU9qthZztr44jYRRwUpMjfmIbG4Y0+EUTwJRbo
 44A1RWJQtQ+Iuo6JQKPKBO2a8A5T0NBsY90bGP0/FopGieT7w0Jz32JVHL1ME3vE1Vh6CDIolItxQU6dz2xOb1J+qBfm2db9GJtbJW1DXR6bwirzCRruu7qn
 17715fCcIi6QQUtHcjt1+Nd0geITbH0VRQS5Y2mDgBpXnVz1a18G96gmOsObR4sikTcU1zTz
Subject: Re: [Buildroot] [PATCH v3 4/6] package/python-web2py: security bump
 to version 3.4.1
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

> +PYTHON_WEB2PY_VERSION_UPSTREAM = 3.4.1

I checked the 3.4.1 archive and the password hook. The target needs
rocket3 and generating the password needs a separate host import. I'd
keep the new package ahead of this bump so that intermediate
configurations still work. On ARM the password POST returned 303, but
wget then looped between the login page and the site. I've put the
details in my reply to 6/6.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
