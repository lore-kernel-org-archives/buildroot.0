Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2BE606A326
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 17:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gvxyrrjf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFC68404FF;
	Sun, 27 Dec 2026 17:49:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n-qE4x0_iu8s; Sun, 27 Dec 2026 17:49:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F087F40528
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798393742;
	b=sAlau7OKNGHynmYo2b4ie11bA/sMz2Aboo787P/YEfTqPlZlRw5NoQMnrNSAQVqxgxN/
	 1JC7Ne3jiS/Bqh3PJPYRx/mNWWjezGc/ZHY542Ufrg5M0+D6tCjBigvAcKeYHnEJUMQDh
	 09GtVdR/bz2Hxn7cx00whe1uEOZPD4yngiuPPPVDhGmqVxJWWiUuE7YI24+tLPrRkwKLE
	 t/ri2J3aL8GjoFkbWLcfVmVj7NOgqmHDEgaUHlTeUjrzfitKoI4dWocdG8N6tZLh5k7rd
	 dmf2UiqXr5o3Y4uVP/0A1xpmyTTbOEyCzeiDkbXGmfq+vUW9qDGQkVhKDTqrnNBtRDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798393742;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9OFrw60F4B+0i3xYnuEEipJ9aQpzlxU94+V9KdevXU0=;
	b=RE1A6PkFm1nUSn5okaLGVkEckz56iRmg0Rqs9Wu2+qS2XJ6PhytOb4hqj3kt1Cifc1PO
	 dtrWckYTUBHvIUIguEBlpmPnKOR0loXvY81BIJjCOA5zZ+7WgFw8Z9ALsqTCS1sZBE7Nl
	 Mdrde3dun5Oj6vM11TsiSjjqP7mp9i3hOnhb/0HK0F5N2mc1+GUzMD+KU8uZZ9qWGSPro
	 O7cGeVDuz5fB7yFN0TMSpcIPKAD414EeyP4JGeEYIuthcmS/u7AYzs+UiMy+dEwC4K0Ck
	 Uh5+ojMXeFbkKbV/yXnmSTrjwg8F4nYKXlJ+H1Kee2YFMvssRNC0kh27NcUp6+lF0OA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798393742;
	bh=9OFrw60F4B+0i3xYnuEEipJ9aQpzlxU94+V9KdevXU0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GvxyrrjfKJeLK9z/OlZXrMMvJrQDUgrqxs2gNv+SbMi14tJ8Kzapfmw4/LMpnRM5m
	 Hk02eGa4Ils3BSv/AohhnDPM/0ZGbELPjLufhhCWYCKl+aAAEeGJxf7gpQwoU9fgtp
	 t49ERXmbNr7nldm2nQA+0F0QOV0QQVpbEiEYaYESpWSU0z7trQh6eP11YoemxToTMM
	 I4U+Avpm5AA/lBetwJnRsQCuust3d5RbDnIOnAftiA7ufAGp6Yxn9j1nIt93JKTT4i
	 3+5/ZfTL1HJy5viwiRXRwkQ6/AiSXPo1aEtVeRNe5kiTgPt0FSCRg7TolMm/kXfFwm
	 37TJnlQoVZHww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F087F40528;
	Sun, 27 Dec 2026 17:49:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D0E09D1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:49:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C295740095
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:49:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EVfclVkcbwJ4 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 17:48:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 25D3B4007B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25D3B4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:48:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 853D5C12D45
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:48:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 90CE8604C9;
 Sun, 27 Dec 2026 17:48:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8559011550051; Sun, 27 Dec 2026 18:48:55 +0100 (CET)
Date: Sun, 27 Dec 2026 18:48:54 +0100
To: Gwenhael Goavec-Merou <gwenj@trabucayre.com>
Cc: buildroot@buildroot.org, 
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Message-ID: <azFPQ8tibQAXmHJ6@windsurf>
References: <20261227154243.200670-1-gwenj@trabucayre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227154243.200670-1-gwenj@trabucayre.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/gnuradio: added
 PYBIND11_USE_CROSSCOMPILING to avoids failure when host and target size
 differs (32-bit vs 64-bit)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Thanks for the v2. The commit title is too long. Perhaps just:

       package/gnuradio: fix build failure when host and target have different bitness

On Sun, Dec 27, 2026 at 03:42:42PM +0000, Gwenhael Goavec-Merou wrote:
> From: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
> 
> Since pybind11 commit b628443ad89b6c3ca2c5304613d66d0bb72d193c
> (and its commit
> https://github.com/pybind/pybind11/commit/9b3a2000653a002abe0fe96ce8bd002f9a67f3d4)

Which commit? b628443ad89b6c3ca2c5304613d66d0bb72d193c or
9b3a2000653a002abe0fe96ce8bd002f9a67f3d4?

> The solution is to updates the GNURADIO_CONF_OPTS with

s/updates/update/

> PYBIND11_USE_CROSSCOMPILING=ON to prevent pybind comparing host and target
> pointer size.

But one important information is still missing: since which Buildroot
does this problem exists?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
