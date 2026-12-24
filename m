Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E460606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 13:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o1hhUAUX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F299560757;
	Thu, 24 Dec 2026 13:15:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6lgOhZBKkiq5; Thu, 24 Dec 2026 13:15:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0AF6F606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798118136;
	b=kVp3oKs72zood+BR69D5ZqQ+DL1Ec7mg8923r/5uekX29P9h2oLd8O0USKdG9xQU0UMz
	 h1xLSPbRuCsCDm9DLwUNRRYI/d4MeK5IgNHqysqkhsOn4PKeUTkTAYVD5u9jxcgmfqyF7
	 HtQc13YkKLcQ5NQ5yPZ95bJo/6eNn+p8XtsghKgM1ZBFS/v5S+3d3WpZ7LPCzCkNfFnat
	 Cz+/3/+IKrnoY3ZjoBVlXRW0s+6z+VGwyBhYljHPE/v+iBy5PNaFeihtPX+kkcvZqVsWO
	 N4gmyakIrnJHYC31TrbyxIPooDTNyAg1iaOUVp9+OufMZeI2+uSF2dy+gO5isH59lRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798118136;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AgTPVn75I3LlfZy7iPlfiFPs/M2RElmYcbnJk0WgNCw=;
	b=LZdJEGa5Ea07yrOJQGEXELjH2MWrBVrt4Hg9KonCS3Z/Q/b5r23BAOTPBlGimk+42jOX
	 VtiIltBF6pjfXcMu7gRbW5uf5rtDxKn+vkI5FLKlPbOLtcS7raQzBP8g0BoGexlEAzkxW
	 eeQCjcV0Q8Mvl8vVnVN/W92E6SfGDP5R66XK+z5ctXAXge+cQhmJvHyukXqBKxBAxTZJ6
	 fVCoCANQZKsX304swZlj7lmLyE8TXxCkFIlsFgtK0BkGpykEiOzp+Ex5riJt7oc2g3Q19
	 ZFdrK1dQ2vAXkXx7qgFKj5hfrXkFbL8D9J7ib09eO9Hgh2/43rVIPY1hFARARHDiR9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798118136;
	bh=AgTPVn75I3LlfZy7iPlfiFPs/M2RElmYcbnJk0WgNCw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=o1hhUAUXAJjH/RLYgVCnu+4FWglwFMcNjduemKMOBBkL5XEi8ZZblsLQ2idosYRhv
	 x2H95GHDpoYkBWFpx1njuVB5UUaG1GxUhsj5nVZQQibK6T0w6BltzUDnkNcvfZOUbt
	 BOWxMHaWCmiU9+MRLMnPrMmGDLTouw3DCIjNBIfbsG/7o54+0BjqVaNfiUlutShTUl
	 8Exn2a98vwIqTPNNqH2rPT9akIFV1Ye6E59+xjpzQt07fxxQ4Ql3b6xOs9fWtzADbW
	 YEoV9WrR8YgMfrPfMU4j8riZfkfTmJM3U+8ij7yj2p9XuPbHz1B6+T/X0s1Irkeo3F
	 slhphTjTuXPvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AF6F606E9;
	Thu, 24 Dec 2026 13:15:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EE0275
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:15:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60C2740B8F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NH7GaXryin0K for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 13:15:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A2BFA40B41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A2BFA40B41
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:15:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id ED166C0D61A;
 Thu, 24 Dec 2026 13:15:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C2044604ED;
 Thu, 24 Dec 2026 13:15:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ABDD8103C13ED; Thu, 24 Dec 2026 14:15:29 +0100 (CET)
Date: Thu, 24 Dec 2026 14:15:28 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay0ariVLmF0DxFSQ@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <0c8afd4287dacc70711fee66910e7a8e39c786a5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0c8afd4287dacc70711fee66910e7a8e39c786a5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 05/10] package/libtorrent: make openssl
 mandatory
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

On Thu, Dec 24, 2026 at 09:54:40AM +0100, Giulio Benetti wrote:
> Since version 0.15.3 libtorrent unconditionally checks for libcrypto in
> TORRENT_CHECK_OPENSSL. The --disable-openssl option no longer prevents
> configure from failing when OpenSSL is missing.

This explanation is wrong: the --disable-openssl option no longer
exists at all.

It's visible in the autobuilder log, which says:

configure: WARNING: unrecognized options: --disable-gtk-doc, --disable-gtk-doc-html, --disable-doc, --disable-docs, --disable-documentation, --with-xmlto, --with-fop, --enable-ipv6, --disable-nls, --with-zlib, --disable-openssl

And it's been removed by upstream commit
https://github.com/rakshasa/libtorrent/commit/364b8f4edd5b9d0bbc57aa28fb74c1fca86816e4,
which is in 0.15.3.

So, the fix is correct, but the commit log is wrong. I'm not sure how
the AI missed that?

Could you look into this?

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
