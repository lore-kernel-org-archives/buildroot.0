Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690AF606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 19:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kd6VFgfZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0mKZnvh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 325D840B25;
	Sat, 19 Dec 2026 19:35:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9-60B4g9M_9; Sat, 19 Dec 2026 19:35:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 218C440B3B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797708951;
	b=GpvLe9aJgjVQ2LVrUCsu7KzVtQZz/IvoDppJD0Rmv5uEhzwTTULGly8lDgFSx6Rh7S0+
	 0XIhhDVKyFwEhVzJu6oSaTPV6rXFxy4wVCHqbtkWKDbWnBQyNtHjtx5k/Zs+cvyJxA/dU
	 ax04vCvlG2pR6mDDtKws4zNZQhzpQzko7EeBQHqdDeQnF1tXikOWmtKKDXRpXZfq4z4oA
	 7TdCTsawQHjBN9kCShEnqrgIT7Yi9yagjWUafLFGWhhgO7oM7Tu6FeLr+Sfks9GMCWMoq
	 Aabs6HBu/TmRop4nTo6fkTNhA7duAMuR0eUNWHrzJl05gefBpeEds6HA91E/4PGsYsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797708951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9ZDvTjFdPjKsv4P2j1MD6RASwwrz8tIfnQW7ET2g4p0=;
	b=fyfwmlzaLfRn6pCglnUPOwR1W2X00muqrxwGMhj1BPlyOyvnpYInabYVgjyM8Q+xDd3T
	 2ZWi8C5XCO0bJVvM0l9kLl01YS47mG7kaUrEbu0zTPOzTEwrW3pdayNVRLusy+SDmWpf4
	 y6yZVoE6Ytg317cXRtaaqx+Y5rE/Il3/UWw4+UAvlg6av6uvkOedGPxBo2+/Kf4sOwnZ/
	 IRXvQIaq++TVpTtKj6isAV2VWqpuxcQTb2G+gDPnVwa9yJ4PXymv5XzmSyh15EYQAhfTB
	 6S8IaRu9vLyCv+RyKdXLZroDcuTQM/v65iBRLwCyCtDYx9z4KEXU4QQ22gOFgipnEqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797708951;
	bh=9ZDvTjFdPjKsv4P2j1MD6RASwwrz8tIfnQW7ET2g4p0=;
	h=Date:From:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=kd6VFgfZJg59KjfxdJAbQQlgliKXs3yTg0GwPeX9X2BYnkXKZ1IFRUTNrf4Oz8EVW
	 O9NZi8qbPv5jOaSlHmhUF1ALBSdy0ZId6d/Ksg8LZhaGHMALsfPAileqlLy7oVhjp+
	 wj7+OYqgcNfKXOMfbDVf+WNq08b4cX7MV3rvNp4LdSStuqwCQoq0R0lV3629bpoDG6
	 J+Vru3N4EefX8exUMEI3J644q8rBW2A2b//MIGjuq3eWe+fK4l9J3uFoybg2iciTjC
	 7FtwXoXCgEsOzMTfWyRh6eLvWfCXTIHKWf3qfvDz0RYBFP+cjre84Fd5+WvQlmC8+u
	 7OFpPnR5Hfmmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 218C440B3B;
	Sat, 19 Dec 2026 19:35:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B9451C6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 19:35:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6C6B60628
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 19:35:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K_OCWObpmzb3 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 19:35:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B09DB60626
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::129; helo=mail-lf1-x129.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=F0mKZnvh
Received: from mail-lf1-x129.google.com (mail-lf1-x129.google.com
 [IPv6:2a00:1450:4864:20::129])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B09DB60626
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 19:35:47 +0000 (UTC)
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c54aa00e9bso2414604e87.0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797708945; x=1798313745; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5E+bHBEuvj8pYlJU5FUfMXu7wTzdG9pKmUUZYl5X+QU=;
 b=F0mKZnvhmFanTif4ngdMQg53YK+mMEJ+OKwHVzYIXapthzAbZh7dKO4PtMLbA+8Bnl
 jTG7eM9ftZTNfl08Qn3AyWaI7Pdie79dbm2X46u5G5G/WoipOipNxwksj+lXjCdqYF1m
 3hWhgu9amDlHjiCvmdmKfc/hWAsR4BIIEP0bbHbMC2ol9dXSr15iV4K4Gdb4Fi3xrQYU
 oI5zWEf9pmE9e9tJeAnp6hSpeB1iF7s/pXVKFFNTFMA+EHfac9FHel+kI5u23p5Kno2s
 9sz9iDwv/w9Rth/UB7refC6diCIBt8N6LiZylQycXtaCk14wi4YPdx4AF3vf3B96GynZ
 Wr5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797708945; x=1798313745;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5E+bHBEuvj8pYlJU5FUfMXu7wTzdG9pKmUUZYl5X+QU=;
 b=ePD2rdnghAEYS6GZSigyPGj/ZwhkW6SQrGn2u9N8x0ntfYIqr8mbgOVfySiUtfmH+K
 JEY20XhieeGkDrNV4kTqPj/i4OwsVSd4cYcX080dGXwye9xiKoimSTNRal+YpMi6Sy5w
 Rij4taZhX1uv4V2cGnN+PULRVGkORjBST++RX7z1IBtYQYfDP5gR4WD0g5AjTKBIyCp1
 J2Da/iKkT2S88AVyiJVL6YIafIIOWxQB2NQifzzOFM43nYG8MYyRi+2SZ9HfYPnQA/aS
 ChyW+POMor2YM8BQMDvBaMwVgQjwk1PBYH8LDsxDU7q20WMKlz9WJacgfi7UIQoJK+eY
 9FWA==
X-Gm-Message-State: AB4q+uGjTNZ9rEzNhZQFfsoEu2YSt5yXTlw4PUoc1PYO/pTnJNTyswIU
 ZMSpPeVOAvJGZkgy29xVg9hIiynjrMI9HqvoDidQxKWuYYMX/AfDHu/oMCeJ8XgP
X-Gm-Gg: AZFdTZcbbJnQPFkiUxWj4sMJOsEyI0R99T+rvN19WLk59QibBHcCAqtcV0GehoBimC5
 2EFTH7EyHcp9QP9SbqBHMJGICaZFb9UqRZjDvUFUZzlfCHujNza8C409azYdiW5GoMZgvuoEBA1
 TRVvpcBWfGRk8z8G2hKoGbmwcdWexwPkjNVrQ6OTZNqTfNbrNg9vwAN1A7OZq3g15ZdOtgPmc8J
 Fi1ymi3CeTWpmgOkctWfiD76z89iQH7ffipbEAjgjN4dDGqZJorvfJ0psvVoe2CV0pnVtuJenDT
 BKRa04sVsTUvHhlsvu0s+6wCXiM4lGwBjLTECkP8lvznRLHyBJ/+IkMDk/l39/VFLO2kVQ3kNG+
 Air/hooJWdgZGhFU3oY+fCX+Czg6XOkHCdXqoSbRIioHk84XDo9kS2aSrwb090Q0Xnq8NTH+y/r
 ak1/j9zsHd+JE+5jG/k/qtK7kjEZpEXGLGtRYsTFOKQKbZ2w7KsnPn44b+mEs2y0NFsLQXip8Gy
 9Zba39Jbs4OsGw/zgRppD2rskYyBOJKUbblymiftSJyzaAXHib1hc362u09hZgeoH6l6y/IIkxB
 DoxG6PlHaVf3vtcA5L9P/Onw5WXnulXf9H83X/R31dgl
X-Received: by 2002:a05:6512:10c3:b0:5c5:7c50:995 with SMTP id
 2adb3069b0e04-5c580a6bacfmr444792e87.67.1797708945144; 
 Sat, 19 Dec 2026 11:35:45 -0800 (PST)
Received: from curiosity ([5.188.167.245]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be48b26280sm7012711fa.3.2026.12.19.11.35.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 11:35:44 -0800 (PST)
Date: Sat, 19 Dec 2026 22:35:39 +0300
From: Sergey Matyukevich <geomatsi@gmail.com>
To: Vladimir Savelev <anykey196@gmail.com>
Message-ID: <aybci_-t4eVYEVwT@curiosity>
References: <20261219165312.2490905-1-anykey196@gmail.com>
 <20261219165312.2490905-2-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219165312.2490905-2-anykey196@gmail.com>
Subject: Re: [Buildroot] [PATCH 1/3] board/orangepi/orangepi-zero2w: add
 Linux patches for Ethernet support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On Sat, Dec 19, 2026 at 09:53:10PM +0500, Vladimir Savelev wrote:
> The OrangePi Zero 2W has no on-board Ethernet; a 100 Mbit port is
> available on the optional 24-pin expansion board, whose X-Powers
> AC200/AC300 EPHY is connected to EMAC1 in RMII mode.
> 
> Support for the H616 EMAC1, the AC200 MFD, the AC200/AC300 EPHY PHY
> driver and the H616 PWM controller (providing the 24 MHz PHY reference
> clock through PWM5) has been merged for Linux v7.4, except for the
> H616 PWM driver and the DT enablement which are still under review.
> Backport them to the 6.12 kernel used by this defconfig, with the
> 6.12 API adaptations and the fixes required to make the link come up
> on the expansion board.

Linux v7.4 is expected to be released either tomorrow or next weekend.
So we can expect v7.4 to become available in Buildroot within the next
few weeks.

This year, I promised Santa Claus that I would be more diligent and bump
all my Oranges (as listed in the DEVELOPERS file) to the upcoming new
LTS kernel. So, if that works for you, I would suggest waiting for a
while and resubmitting your series once orangepi-zero2w has been bumped
to v7.4. IIUC this should reduce the amount of backporting you need to do.

Regards,
Sergey
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
