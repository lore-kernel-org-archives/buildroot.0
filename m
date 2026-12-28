Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AB6606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P+MmvR2D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C98B6068C;
	Mon, 28 Dec 2026 09:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jd56wNGwtcfH; Mon, 28 Dec 2026 09:11:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8EDCF6065D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798449102;
	b=V3ehD9yzqCsg9bBuqoxW8fcNBfA6l/pxgj781ifbj24rN9qeWGLj3xxcoMoqkbLX9rrg
	 08kDk9T3xYrpWQS1r18pZ7vD09XSclOFhq1PSelR9BiL6AJ85O3RtdwW+Ev/sk1h6D5Qb
	 qNi3ntAAH9qCRv4JS21W5+FvWur1V+/T96ErVmnAhal5RLwHMkCSAZhRWVM8KgjNEDIRM
	 I8u2BrDvEOqPIZowZu/j1U/BYrpJeEU7NkVh/I0YBqVss99KugItMYVtmHPY4UIq7U6mX
	 D9mmRaElgWSyiVOnG/ymFsd/tHSIbzwUslPW58w+iBSEyPDA2ygxpGf8QiXXipKwVpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798449102;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kwruPGJPDXRFVDr1rcs12Lpc9BbmeTEGDPTdQ/yT+pg=;
	b=YuddkL4gT8Q1oYh2E+b13zvtlAse+HtrzsNdJZpkwLTkNEJ6dYRO/fOnME5BiSX4qJlv
	 12fly/dHmo/dDMhfCvaiheXG1uEDLZcbELQ6Y/Q3DnLufofbuKVD7jmaydMbBqsRE1slV
	 XbRmb5orKyzsMxq9AIqJE8dE6Nm3vMokweH5ZoDDCpzlc52FxDEU5F6YYSFaUOd3xwm/b
	 iyns9W/WQ50TE74qzGCrSp/XG2eQBKWAo7P3H//XTfESH9o1RtzYd9epkHxaWAjBTBx9l
	 /MKthNU1jy4GoUIHM9cgR6rR7BZyMwZKcrxnBtaJvBf4Ghyoy23v4EitI+B4o6XyTGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798449102;
	bh=kwruPGJPDXRFVDr1rcs12Lpc9BbmeTEGDPTdQ/yT+pg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=P+MmvR2DO4HjWcfh2QWxTd/7So0jKRoEn8KMGRX/O8dZ6al7tMXruN2dmCHrSkgEU
	 ESNCrD1YtIk8hNYUODHADI0qUJatt2L+gfK1SlgL/NtK/g5C1bdAoD/lAJcWmk9P22
	 rCumf5GwKR5uZmYM87Mb0axEkYDkj8zW+rrttSCocIQ3VlAmtBWv39h3jNqPBnhB2c
	 LpYYp/7psC7HpcKbBy7z3mp5uTKelxH7ZYYDRco9368bPJNm7im3N1pKtzRODW7dVh
	 E2KpBK5SGkeyeqNTL3XfnfB15c37qnV8ZpPcdngg3ri+EtXPRMs0LOpqWb7hZiHixI
	 /Qge5F++Xl/kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EDCF6065D;
	Mon, 28 Dec 2026 09:11:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A38861A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:11:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A0F956065D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r7mMzgZG_j6l for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C08D360658
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C08D360658
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:11:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D1CF31A1C76
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:11:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9E89960776;
 Mon, 28 Dec 2026 09:11:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7186D11550051; Mon, 28 Dec 2026 10:11:36 +0100 (CET)
Date: Mon, 28 Dec 2026 10:11:34 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Philipp Richter <richterphilipp.pops@gmail.com>
Message-ID: <azInqt83HZ1G-F84@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/10] package/libtorrent-rasterbar: fix
 build with uClibc LinuxThreads
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:35:55PM +0100, Giulio Benetti wrote:
> ++#if !defined(__UCLIBC_HAS_LINUXTHREADS__)
> + #define TORRENT_HAS_PTHREAD_SET_NAME 1
> ++#endif

libtorrent uses autotools, so please add a configure.ac test for
pthread_set_name() and use it when it's available.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
