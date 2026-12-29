Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF227606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jAJL5MDT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB3DE806F6;
	Tue, 29 Dec 2026 09:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Anv89scUfksr; Tue, 29 Dec 2026 09:17:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E943E80799
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535877;
	b=hq2OYKkonOMqtZqeOUnGhwzJi7JaNUsL9/CqGFHP9QJKkoZTj6PWVOwM2zNiSgLGXjFI
	 Mlge6NWUNxkill2kULHUN6l1vh7ZCrEnFcwgvgvGDBLIYJ/VgZJlNpClKxjoyfw1dXzBE
	 N+VLflqybETh8cZW5QrOjyZVritGB7bwt4wBqmcze3T701sCWhudjJBFoERYf8srDj6yF
	 PzyaM7kdH9+LNgWLblkRHSs8LB9VCHEbtOn57hGUlkCUTknaoqfDIWocIim9v6YbueioU
	 jhU3iwPuaAIU3fsFIQTDkQXQbPdq/qNEB4GF0NitmjF+e60IUMLlp/3DI9ahXHpeoag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535877;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=A9qFah6VR5DNp3RQgB7I4uyAhmxMXeT57R7r7/P7eYY=;
	b=UC6zDVOQtOC/0062dqtqWLfYjv7aYLxVx7PCyIz9dQJZhxAHUYa6e2JJSxtUEM8q3iru
	 8p9A9OJXWgnP1wo/SX5ql/hutpN34eD41+x9OTpR1SgDInqTN6Mlf0qpeB4Bo1FQQWFlA
	 LkVThzH3VZafFj2r2wjwraa8RfUvUWDaH+9mJHsIGnVEh2d/OQkPGdAQ4y1Xntd5OSqgS
	 gru18ZJzNN3dX0/aw2+ZLKnBcnc3OrxWL21TvqAfpfPZXQyXztOtgOVSVpkua4qy89Pbq
	 WocBFeMZk9FbHsHuxXXnvNI5BKvPwW1BJ20oApOvjpCaiFIwIkkjYFMkq3b+mZTHsFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535877;
	bh=A9qFah6VR5DNp3RQgB7I4uyAhmxMXeT57R7r7/P7eYY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jAJL5MDT67mK4DrWpWtQZuKdVmYmA2f6xylcVZTle2gFqqLzHJxC3hPaDJV8CBDVY
	 OXacSU4O/fE+rP4qabLPbqYdBH7rtIfX7+MvaE2xlU8bGL/eHbW7qTRiogpeelN1EM
	 Ry9/8/gLgxZ9TxqofQvOr7kRWQFzeTTfQlBjnNRQoMLglrPzLnwPDzuasdmP0XrE0U
	 b+8KxJHKc5nT7yIDmvpoXG/8ro/r9J1V+3n4Od8b/LqwM//VH/PN+AMtaigH2QrgPT
	 gQiv3MGXBHlDj3w2ofUMmP8KdO5TTtWgxEgUQ7NKd3Ge42QJN14debXY0GSJlLwqYX
	 /MQBU1eSeqxoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E943E80799;
	Tue, 29 Dec 2026 09:17:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E622DD3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:17:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CC8F8403F5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K474XbCdqk_I for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:17:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CB8D9403F0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB8D9403F0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:17:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 27CBAC12D6C;
 Tue, 29 Dec 2026 09:17:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B05DE60772;
 Tue, 29 Dec 2026 09:17:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7FE5811550051; Tue, 29 Dec 2026 10:17:50 +0100 (CET)
Date: Tue, 29 Dec 2026 10:17:49 +0100
To: William Sherrer <william.sherrer1@gmail.com>
Cc: buildroot@buildroot.org, giulio.benetti@benettiengineering.com
Message-ID: <azN59xCoPqlzhcRW@windsurf>
References: <20260312173714.1428063-1-william.sherrer1@gmail.com>
 <20261228175614.3709502-1-william.sherrer1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228175614.3709502-1-william.sherrer1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/1] package/pkg-cargo: add support for a
 crates.io mirror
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello William,

Thanks for your patch.

On Mon, Dec 28, 2026 at 12:56:14PM -0500, William Sherrer wrote:
> Cargo packages are vendored at download time with the "cargo vendor"
> command. This always fetches crates from crates.io. On a network without
> internet access, a package that is not already vendored could not be
> downloaded, even when a local mirror is available.

So far so good.

> "cargo vendor" ignores crate source replacement unless

What is "crate source replacement"?

> `--respect-source-config` is passed which means a mirror configured in a
> config.toml has no effect.

And? Is this to say that "we could have used config.toml, but we cannot"?

> Add a BR2_CARGO_MIRROR option, similar to BR2_GOPROXY. When it is set,
> pass `--respect-source-config` and the mirror URL to "cargo vendor". It
> defaults to an empty string, so nothing changes. The URL is passed as a
> variable in PKG_COMMON_CARGO_ENV so that Python or other packages that
> vendor crates can use the mirror too.
> 
> The mirror is defined as a registry rather than a source, because cargo
> rejects two sources with the same URL. This happens when the user's own
> `~/.cargo/config.toml` already points to the same mirror.
> 
> Signed-off-by: William Sherrer <william.sherrer1@gmail.com>

The patch looks good to me, but some parts of the commit message are
confusing (have they been written by an LLM?).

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
