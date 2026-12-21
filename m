Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649A8606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 20:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LS4pHmlS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25EE0605F3;
	Mon, 21 Dec 2026 20:14:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dRWp75gc2Sau; Mon, 21 Dec 2026 20:14:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5497360603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797884071;
	b=dWvugFpm+BVd7V9kYbNYdau+JvFURTI7UVf44KzrT0VEaG43R81KX6Df8kICzB1Z6VP9
	 BCqRswL19iP42hy4t8lqL3FQ2XSvs+z9ufL23pG1O+k+XvM2acsdrOyGHcN6V6Ssldk7d
	 UCChqvlOeEdC97AJzcpzrsfyHnXA7w65RKnkpms1gTM5lF3f8IKDteNRVNXgpEgiAP/1y
	 xEfhJSoPdPOBg/REwQ/uVkzM+Dg+fkm14IjErpsfyKKVWdpJOR1KN5psGr7ihCkPiVJrs
	 zfhsWWQvtBTIPS+/VgbKvidXYdNVg0wT7Qp/RIpf2VJ/wBYwKTtFIGQlUYYv+1JxZPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797884071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:References:Content-Language:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=w4PKuwJxSzg8LR+t6ZN6i5Uf479hp0VgE2gFGsMtLrw=;
	b=SAqwUYreoWOp63XYvW1qbZ2tyQC+TpHuD/g+Yg6f5SX+apsNQ72KT0OC+wTGYsUh6OTT
	 GjFCRznviJCHwEMgYAgTFolWM5oiQVoB/YtwTOSZ6wEq/aH14GSBF3e2aSRT4xtZ4mWpd
	 dI4QOCW4BXdzFD69l57lfIcu6wulKJFutysThDezbeI3Nz24PP94ptEmHeQTZ70pf25OV
	 RspLWqU36yQVQ6OioVmYG8/3LRjkzuV5lMxGaTcwLvtR/6TvyjcEtfx1fFldXc8cYeaXU
	 MsVL8MIXERDoCPE3Tyw92JVmMpKrgygNkWfhUD96Adjf6zaOrUs9efsz2Kg1sof7Pzg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797884071;
	bh=w4PKuwJxSzg8LR+t6ZN6i5Uf479hp0VgE2gFGsMtLrw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LS4pHmlSVHyEh7dZ4SBHHHCQ2UXa/bgB1EE0DBoUDBDsudzMThAUnnkdjZXplu82Q
	 DjZ2rffT4XYjDFf9IfqCM/B5ZMRCXfuRiDiKTkUWdlBWJ4MCzLohmTQgfxj3UK5UHz
	 capsacJswBZcsNH8K/9n6SUqoKQrNKVjGALMoLsXMaMFUTM/pHewmYoZDAovBA6uub
	 lAfv9WYFBfZEt5wdoh9Z589KSWwB5rEv9h6TmGwLz5IhJ2k9lgCxWYyM0MAUbWtX6M
	 Zr19Vc6s7AAzeLrTFd/1MXuoY7jQVY3jKnz0bwkSeCvwLCAZZjyAnQbK1Geih7mjfH
	 NgJ+7ZlZqsN+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5497360603;
	Mon, 21 Dec 2026 20:14:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F4A26C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:14:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D852401E1
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:14:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xsdZvA5ms5jt for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 20:14:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9ADBC40173
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9ADBC40173
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:14:27 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso1044555e9.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 12:14:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797884066; x=1798488866;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S/MasALbi9BjDEHZm+q1WRuWlsIN8PgLJrbHE6mOv7Q=;
 b=z7NH5F+UfQR+llR65nfaYPK/Zf4a+3aKeofSY6t9tgH1JV42jLiuDd/LoX36OP77L5
 3TGxVB/r4pfTPYgLsbOZMnCv0OpTm3VnEeh5q8Z4zSmfB1fDvwRUCdSJ+fs/ms+9LY79
 8FsQ8Rl2AMWJ+NDar4fE/CI62czWGV90rdZObweyW64QMLDyjDADhlaou8yN6tqqprBG
 l6OKTM2e5sv55i9Ny9MA3D0shTbFMpghmHPhyCSH9ejtTZ09/YDLNV0V73QxA3XuMMIo
 QZ94+rllQsp2Zp4qxm9qzJAaQ6Le466c7eW4MvsCadb26FPteccvUAlseFa21tdkY8Ab
 AfIg==
X-Forwarded-Encrypted: i=1;
 AL+hErG5reJCxdzgVlkZfcguSXWnsOL+nGUgSVSpmaiDEaVi4ULxV83nePn/c/cp1AoX87WkpniwdgLpet0=@buildroot.org
X-Gm-Message-State: AB4q+uGhDM0kisp3lFgyVy7QhxLj6FYcspqzQafnQGL+idv5pEfrvLYd
 VC7H/XgVxyoXXrAQ3VUqnzA2jV7pmDmDkSlKEneDTWquYY+2EfbKeJMvyUNOQz8PDh8=
X-Gm-Gg: AZFdTZc5fhNYZkfXZr4B9tbiuarh4jLbrOMnukBfkdO2BlmPKogpBbzUMhfVB9EuqJO
 ow6tbBuH684M5gAYtQBSH6pjra7wqIoMvqLBF/evJGtZm2YriDIpYBJmHBkQK8uPvVJfAYsASL1
 c/0tgr2yq7qixgDgGInbPAxr2U1Hdsz3jdZi8SscUmN4NjOXe33Jwv8FS4XV9Sn9qmk0lqaHIC7
 /1ycWDOGnolfoMVB/bXFku5ggoo9u1zTtX/SJli0h1yZRQanvZ4q7Pv9Q2VOijUyaTzW2ZfIHVo
 CtXstQxmU+NE1fQZ9su0rFHnO0k7Y2+AvxxHhUgauW83grsfqfumWuFJipcW/7HBhd+T8nHRPLg
 h0oi9L8vD7x+FV+ZN+M2NJJ2oaO+O/iQLNLJJnbKpAW0v2pCSjVqvKlRzEpsvJNxuPYTnk0+785
 rATwYNw9G3GSpZCJIx7ATw16++Kl6CMLClrvSBOZ7UABDhcNOoFdZ0L5OnhrV2zvbbxTvlJHvnM
 Xc984enyVn3zJCrQvnlvjKutevShcsEanHfRDtijl1q33g8LGRCh0n2N8QHENWMYPyRmJilBuOs
 I97oeIiUHP93KgUJ+zr3hI6NqT24+dCEevwzbgyb+WcruSTQX0lPQ4IFup0Xv6yVR7ysvRXYmJr
 ca7D3A3yYp5lkhJz5ih0sMFAcLUO4vbr4vOKCucHidxiemAvpa+gzvKM=
X-Received: by 2002:a05:600c:3e83:b0:4bd:8a16:c794 with SMTP id
 5b1f17b1804b1-4bdb256b2d3mr133451475e9.11.1797884066183; 
 Mon, 21 Dec 2026 12:14:26 -0800 (PST)
Received: from ?IPV6:2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a?
 ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm2363795e9.10.2026.12.21.12.14.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 12:14:25 -0800 (PST)
Message-ID: <5aecb7c6-61e1-4665-97f7-5aa11a6c034d@mind.be>
Date: Mon, 21 Dec 2026 21:14:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julien Olivain <ju.o@free.fr>, buildroot@buildroot.org
Cc: Lothar Felten <lothar.felten@gmail.com>
References: <20261124194926.1160092-1-ju.o@free.fr>
Content-Language: en-US
In-Reply-To: <20261124194926.1160092-1-ju.o@free.fr>
Subject: Re: [Buildroot] [PATCH 1/2] configs/beaglebone_qt5: remove defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 24/11/26 20:49, Julien Olivain via buildroot wrote:
> The configs/beaglebone_qt5_defconfig has not been maintained for some
> time. It uses a Kernel 4.19 which is end-of-life since December 2024.
> Qt5 is also end-of-life.
>
> It was also decided in [1] that Buildroot should keep only minimal
> defconfigs. Extra demos could be kept in board readme.txt and/or extra
> config fragments.
>
> For those reasons, this commit removes this defconfig.
>
> [1] https://elinux.org/Buildroot:DeveloperDaysELCE2024#Rules_for_defconfigs
>
> Signed-off-by: Julien Olivain <ju.o@free.fr>

Acked-by: Titouan Christophe <titouan.christophe@mind.be>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
