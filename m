Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C06606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 13:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dbqAEas5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D34560718;
	Mon, 14 Dec 2026 13:10:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03nSaGD_jeZd; Mon, 14 Dec 2026 13:10:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E8D2E606EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797253803;
	b=arpcPr65g4hYW9fDtofjL54wAuZDJvVaxjY8H0jQutMo5tlSfOrG6UBuK0gpFI3GIlr9
	 eShclPlZgUoszKCfsCmpoRghRhO4zPfaqOFrJIpmb8jm0j1Wi67vRWtUchhk9hBcEwjt2
	 yvMzqVtbKyU+33fQVbYDGpqN6JbDXWRSlt4nGvROxofO6SA0kXBOkdjDNFcGdHc0iIpnj
	 PhlA9oOayvZDfiUw+3HnTh8c4Hfz/4/fOhLDEtiH5iSqREUo1VbSjPp5aaEiktKx/15n2
	 hPJmcAZD1HdVt0octt3UbFJCMM1jqI18zeSNDIq68264sobzuOTXDTZksr+pWX5yb7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dDE2Tkv5JY+iAQWrbFIzsuzrtNFX86EDDxjci8kDV0U=;
	b=H/VzszA8anmFfQkS1VMzxysI+v/+o2pUHLC8h9iqVZzi91q6Fi8z9z9F9N+CLzG0IwvV
	 8xyZZeI3cP4kxCBdD9seaD4eGqZ29REYS9nDwfJKXhjfuXnxsPJ/nNEjUqQ21MKPmr3Bo
	 mdfpLzpUMuirEiXR5PABFsk6SZPRrTH9mjaoHNcVLub/rd0vBVu//RS3339+UY5c35M5G
	 mVZu8zZySiRBYSndsxwZO4DyiFtrSiOMj0C4U3DFjXfD39M50U0SISix75hMUo/WA1Z0+
	 ud1y2zwfNFNXKxp87zxNqXEkd21gT7neVsq7KwlBEQrW+WER8Hz3cV0h8l1s6Mc+9TQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797253803;
	bh=dDE2Tkv5JY+iAQWrbFIzsuzrtNFX86EDDxjci8kDV0U=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dbqAEas5WMagxnv7H9fzSkPz4EVFEzvSIRu4DEqUBoM8LVhS83LRKDV46glSDjfpX
	 Nex292m0wophWb6n5HQ/u7Yafw9Ykk/ao+ArSxXX6j6BFbF4m7OvsQXJvS9AdvvZ+E
	 054TFzcQTkBgIqT6sEdCo3waffYgCe2mbAGsLQ82RsTS7nOxFV8Wndmyj8tL2AX+nV
	 GxTuBXj490KP23XKE0E1YZlIVIjpcVbOT9TZTh68/yJhYEbbF3F86EBW35YSP4jo1N
	 N0PAwR0uYbvOjQyq5VlDrJLItSwJSvRuFmT7GGeHxaHdMhPX5Cikg2MS0MuZWUrO9Z
	 XLrZSI5BAclqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8D2E606EF;
	Mon, 14 Dec 2026 13:10:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF60F2DF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:10:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E0E3840130
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:10:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JfLq3wxK9HsN for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 13:10:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E8E0B400E2
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.27.42.1
Received-SPF: Softfail (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ignacy.gawedzki@green-communications.fr;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=green-communications.fr
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E8E0B400E2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:09:57 +0000 (UTC)
Received: from mail.qult.net (unknown [IPv6:2a01:e34:ec12:1270::2])
 by smtp1-g21.free.fr (Postfix) with ESMTPS id C88E3B00563
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 14:09:55 +0100 (CET)
Received: from zenon.in.qult.net ([192.168.64.1] helo=zenon.qult.net)
 by mail.qult.net with esmtps (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.97)
 (envelope-from <ignacy.gawedzki@green-communications.fr>)
 id 1xd5oR-00000008dG8-288X; Mon, 14 Dec 2026 14:09:55 +0100
Received: from ig by zenon.qult.net with local (Exim 4.99.4)
 (envelope-from <ignacy.gawedzki@green-communications.fr>)
 id 1xd5oP-0000000Cnti-0EL5; Mon, 14 Dec 2026 14:09:53 +0100
Date: Mon, 14 Dec 2026 14:09:53 +0100
From: Ignacy =?utf-8?B?R2F3xJlkemtp?= <ignacy.gawedzki@green-communications.fr>
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <ax_ppvdedrlF4lDG@zenon.in.qult.net>
References: <axwE4a2eTLybT3Pt@zenon.in.qult.net>
 <2ec00207-c121-49b8-a614-ebf815b31364@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <2ec00207-c121-49b8-a614-ebf815b31364@bubu1.eu>
Subject: Re: [Buildroot] [PATCH] Makefile: fix setting of SOURCE_DATE_EPOCH
 with git.
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_SOFTFAIL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:27:28PM +0100, thus spake Marcus Hoffmann:
> Hi Ignacy,
> =

> [...]
> =

> Do we actually need the if guard? I suppose it doesn't hurt, but it's not
> explained in the commit message if this actually fixes anything over just
> switching the call to $(call qstrip,$(BR2_GIT). Could you clarify this?

If $(GIT) expands to nothing, then we're trying to run "log ..." in a
shell.  I think it's a good thing not to even attempt that if we don't
know what a potential "log" command would do if it happends to exist.

Cheers,

Ignacy

-- =

Ignacy Gaw=EAdzki
R&D Engineer
Green Communications
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
