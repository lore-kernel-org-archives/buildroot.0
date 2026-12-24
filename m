Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7F2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DfsLjdmY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A890E60689;
	Thu, 24 Dec 2026 10:58:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mRa_6soW7Agq; Thu, 24 Dec 2026 10:58:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C2084606CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109911;
	b=l3AVtYid2GdG0bKFH9wGgXYZmaKiGdXDs7WFavG/q3/I9LPjfuXpCVbRDnPCImFivQio
	 WdbM77LJ8jl7WyBcigWYFQAinDXTgQnoYU3iAtM3XyAYQFtmLWpGkDhRSDCfqQUw7jaty
	 ebk6Fs3YsqUdKsNAwj4sOy6R+oHbXHu0bpapswHM/cACOCH1btLo5OPX+zqWHxjfw/pyG
	 Knd5UsL+EETduA2swLlK6NcHvjiu3BfAmeJzZQf0su9p7XkLuO7WEqOKSRub6XCmZpvwE
	 5cY69zyB2ne8gkNONdD9SSA44WyHcUo4yFgsPmCLTOD9GLbhZ+CllCE0o5PN+HjadLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=rnQKN3e0KHjvjXV9hUpexIcLkoSj83Xi0uP5j6L4GHU=;
	b=qiVmgjjEwH+cFWHeBsX6A+bik+2qzZ+Qg1aL42n0a7iVgSMA6l+we9DPw64YKK22U6um
	 nU5A4CY48/SfhQIgSx7oEm4n0rwRHXjWFDXK83mUZp448mHqtH/jZVtOEGnTyc6anJVRR
	 n2E6XW3MeXZdk68HQdnalrHVbndo4Kmv+jqEiAY4+ZAiJOcQ391+JxeRb1V77llZouqDS
	 w8qjxT95oa+K6uhFQgmlyO6Z1pfn65jTCWEbrNfnuXAlQUeCSl88tAyExmGWeP4rYc+pX
	 J19LFuOXualRjZFdw6dOsOA5ThFUtiikKQoUj6kmZmXvb692ke+m9NHTKCVCkSHJVVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109911;
	bh=rnQKN3e0KHjvjXV9hUpexIcLkoSj83Xi0uP5j6L4GHU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DfsLjdmYRDwsSQDnF+GLTAGPM7qbXNhQjiOH5TNbUShMgmfr73ac/uL7O1BYU1sZJ
	 z4Qi5z1fjX7Wy5aIuLY7DCpTqTK/kENZ2xItGjA1ej1inlkzxMxTYR1a5l15RiLr6u
	 brCPflx1Hy0pZQAGVuFh47BTS9UlAoFpDdrq2nKaFfd/CY940jGQitTTem5caJKaYC
	 T2miFbH7WaUE2fOfe1K1fE19O7iFb7h7CgXQ5HiwKQaotNoM5qv1o1kWVAP85pVASj
	 8xEE685VZgdEvjF04ROtybd0+NjBj7o8Rl+jzzaxXzdNfB/Ke80DYzxbUrsW0GmEUg
	 SYCwbZlX8CG0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C2084606CA;
	Thu, 24 Dec 2026 10:58:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 467E8D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B9E88114F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YXrQ3An0KCqC for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 13BFA810F2
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 13BFA810F2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:25 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so19952435e9.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109904; x=1798714704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BVx+v3mTItqwyNR7fytIhb8p+LEcyB+iT2H0VBxD+4k=;
 b=eAOsmHnCp8Pj/lbGliO6qFqrG3ytWwWerhsCKdn4tR7z2B5QaElJi/PF0Nfty1bjQu
 Uen9DfRq2jvSgr84FarkrZIWyW0R/7tF8YDponUMgcMk1UV4LaienIx/calXxNniDVXf
 Mok/2vtI+kuc5ANpqzzHw5FC5WHbzsKTaL9IHzYUiN9i1W+rz424TBr5xzr2uUFB/koo
 SOt7gYPKTstKKyNFcRaGU6S0f2QDQ1LhTdv7Vbzvuqki2wq4tfOK5kSpAWJoJUmq91T6
 MpWmDItHjoZg9AnVnG+6jMGGo66gO9sOaFq2QVHlspolRZZL3ENFQkcz5Ow9hKxWGzRd
 C2MA==
X-Gm-Message-State: AB4q+uGGvkWMtl+g7VDdGAgbqDUG44H2fWnowiSgrBJ5Gtv3UDFjV/52
 SSRmIgoQEWhLMbTWvlsrjz+XbLDj531WCeVIytzBzYrsL5Oc+vS9kChYpkBkh+xf95KbHCAspjQ
 zMGDxu1o=
X-Gm-Gg: AZFdTZcLGx82UrdOElDvuc+U1iDKKZeBbY9Qj0sj2DQgT0jblAjTEf0+f2MGrbo6r9U
 Xju68uyfSEW7Vs3LQAzQqcJmwsKWZAZK+Kl4v0xxZQGdYgZWzrcO8pynv6rzxpne/oYR09QGclw
 4k0jSwgcgfsJGxRBPNZzU5EA4ZLvlyRtCTpqOXs473PGIemwS3HTd//pSSyO8fchjyGoH8NvGMB
 WVC8AexqSVhKVNLKuUuIPk7mwDZkdXIEUj3lh28YL3/JWvjLGQp7KplDpME4WyOnl9RFy5gn3iq
 dCfUwivFqZ5yiIHFUJQ9/ScWIXPsM+fOaHi+J3lNZy8YJldLq1XA0IKWmbWpD0qEcA+pGVGsXyG
 NldVpCEjsN6MM2FBsEGINbTONyf0e3sIcn4YoBHLVN9dyiz+Kb2cXhFf8luSh19Pc6lrYGu7wQW
 tshVH5cMW+9F6S4oZW8ei77Zo8jQD7TP2NNgcc1v1lS0NUbhhQo/tuHmTbaSm77CJNJVOKlWvw/
 /OmijMclKGnUdI+wlX1xlDYOxKfnbXWJZpK4xZv8RYQso7db1Y8lU7wFfGfyfk4dX88hRKLvLgW
 P9mKb751eujRNJhI92nZY9vhBVLvUeZeerygJvREl6dW9ZYpNth7
X-Received: by 2002:a05:600c:e546:b0:4bd:84dc:6b53 with SMTP id
 5b1f17b1804b1-4bdcf8b7745mr106888365e9.10.1798109904064; 
 Thu, 24 Dec 2026 02:58:24 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3a8ccb2sm320990105e9.1.2026.12.24.02.58.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:23 -0800 (PST)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:21 +0100
Message-ID: <20261224105823.688130-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214131044.2930997-1-yegorslists@googlemail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/cannelloni: security bump to
 version 2.1.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> For change log, see:
> 
> https://github.com/mguentner/cannelloni/releases/tag/v2.1.3
> 
> 2.1.2 fixed CVE-2026-37539 (an out-of-bounds write via a crafted CAN
> frame length) in the UDP/SCTP parser only. The TCP decoder still took
> the length byte from the peer without a bound, so a TCP peer could send
> a length up to 127 and make decodeFrame() write past the 64 bytes of
> canfd_frame.data. 2.1.3 adds the same CANFD_MAX_DLEN check there.
> 
> There are no other code changes in 2.1.2..2.1.3.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/cannelloni/cannelloni.hash | 2 +-
>  package/cannelloni/cannelloni.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/cannelloni/cannelloni.hash b/package/cannelloni/cannelloni.hash
> index 6b45d497e4..6d430aef26 100644
> --- a/package/cannelloni/cannelloni.hash
> +++ b/package/cannelloni/cannelloni.hash
> @@ -1,3 +1,3 @@
>  # Locally computed
> -sha256  c704707f7dd9f1ed64e9195097809f8882c03b1fa0a79864b8e3bf286521e3d7  cannelloni-2.1.2.tar.gz
> +sha256  26835c1ba7ff2f7267ade2652400ca49c1615fdd13e42b1f8c3ac4c33c4ac683  cannelloni-2.1.3.tar.gz
>  sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  gpl-2.0.txt
> diff --git a/package/cannelloni/cannelloni.mk b/package/cannelloni/cannelloni.mk
> index 2e6a61545e..9f9d69f90a 100644
> --- a/package/cannelloni/cannelloni.mk
> +++ b/package/cannelloni/cannelloni.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -CANNELLONI_VERSION = 2.1.2
> +CANNELLONI_VERSION = 2.1.3
>  CANNELLONI_SITE = $(call github,mguentner,cannelloni,v$(CANNELLONI_VERSION))
>  CANNELLONI_LICENSE = GPL-2.0
>  CANNELLONI_LICENSE_FILES = gpl-2.0.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
