Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D17606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HPIjYZpE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XgmH+mqf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0C556063E;
	Sat, 26 Dec 2026 15:44:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GGwBlCwsFjqJ; Sat, 26 Dec 2026 15:44:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C9E916060D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299847;
	b=Mmf+InjG/cpZPb6hoagHe+TXjrb3iB1KDEQJ+b8vddRo4tEFhdF8UrvJVUx2V2bH7uMg
	 UO4TS/X/zDjqcT5TISEcDkjjYzbpCHFPsdE1kBMLxZWP2sv4IgmDv1HBZgWUSVNSc3sSA
	 DKKx7ttriMxZWRtEyUvKCQnAqJRwwImftkiYj57aK4eX0LEdlTqLw/9oKZPaxItSdL2Mz
	 oGnY3lnDJ360AEIgz0sBm0/TUIUgiECobxliYYJur74ST7J8uyogUWRgDw1RG+YcGHy9X
	 iK+bU4rTMbci9tsK/av+Bkt617UE/kQTUHMJgtaLTuG6rEmN6K4TpMkLaLZVLjcUwiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AW0Vy6GaxluXJbAk/E2fwHD2FLVpdUbxaxdjG8FA+Cg=;
	b=ZfAz9+kDrR3bsaCqQRydl6+tpwFEOqXamgRlqYcrftTPDQpLKfH3i/jE1gDaaSS7ZHCO
	 c2ef5lNB9nx+h3b2zsVqKp9aututxeb4jzDvFUdh9gaQ+gLuQMqLBjvsGS0Q9TrUiuOa+
	 7B8sO4StEflhSGXgMEGiHFOcsfm2+6hh4kQtE2F5ll4FYt3sP+IV0NsHxoK+ZTDeU94g3
	 py3mYuo8Z84YQ/wvxHf/VsuvjLR9Y8UrvE5plbvpoW0a6CA4e8PpqaHiiwK4KNLjYmS8V
	 2nZgYdO6XxvZgE/rrdlcbvU2KRtc5T/yhKnie5u4sEnPW9ZH5ZJXehosLCFGdkFdFVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299847;
	bh=AW0Vy6GaxluXJbAk/E2fwHD2FLVpdUbxaxdjG8FA+Cg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HPIjYZpE8v11qlnaaF10Lr2wvAjyNLX7GticTbHpQo4Lce+PGlHKUNibScLMWvs4s
	 ECK/T6f9R3FHb4gy3HNLx2VEZLrD+xK3DAmUgjGoaNHd7Lh1eVLhBv4XS+its5hsiU
	 csnl/8Opj1/APll1qojG+lp36iAHZWnTde2PhPZGWb+XNcS+DARycoDqF9K9Ezfgov
	 yJycmfMSFnfEXQ+xZMcRH037I6bUIs5F9ER5b6mUsXJspQyPvAcJPORe/FW6dbh9j1
	 rt5kkbE+AtSbTLhH22uF6jYSC3+NydB2CH6Zed0laxUTDDdA0DeEUaX+FHsu170RVY
	 yaO4O6XgUP4FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9E916060D;
	Sat, 26 Dec 2026 15:44:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C74975
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3E66F80C67
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1O6NB1dIpgJ1 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6E30980A58
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XgmH+mqf
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6E30980A58
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:59 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTw3x8CJlct6mhTw6xIZdu; Sat, 26 Dec 2026 16:43:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299838; bh=LZlbWbnGn0cZa/Kyp+mUAuuWdJXUThI1vpyxjlQyxkM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XgmH+mqf7vfayPRQTP1KfQ1LBdcUQCtjT3xp0Ks0Aco47DX67VsMBvE/+KA6bQXUM
 o+8/8wb8Tj55Zg+qBKrJbGNlfKXAZkR3Tn5/upHgNQo6zCIJc5bTNrgKsUZZQ5DBjp
 StqxZH2ROM5cJLVGKE0zfubrIv8bKwzKSOaUukA6VtI6ebFsYoET0ZRkj/Eme5wchm
 NG/85JjsngYWLijAPeRZ97mQ8jF/ZaLyAJ3pdF6AMDpqRHXA2KtygbRstG6ImHKKP5
 +rBd/pRnUIfJqfERQX6l4GDsmyaXCS8NzjJsKyPUXZfw8DsWkQJ8J41/jcAbxysfFF
 Cy/aZSnoNExzA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, joseph.kogut@gmail.com
In-Reply-To: <20261110113906.1970390-1-yegorslists@googlemail.com>
References: <20261110113906.1970390-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:43:58 +0100
Message-ID: <179829983815.3125045.3378870691406882454@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGXLSg0zyp+yGigtas19riJ0IrFy3tWpescBrbICSL4TwT9etJJ0WmnfwomAobD/rWXrzQhPRWUiD930kNERqLPiPR7/zEI4glXNnyPmmPEB0AIstVTl
 mODqw27dsQMOFI07jGrkBJPW4bCU2VQowYtUKXqC9nRVWvwL5UvO9p7wp8fU8rT8fE9oz0ObRZarI2ejHPp6GTSZjLdAWTlQccvLo8pG0DmGzqemCNmpzFr4
 gmr34QSp5WvJM0SxsliB2hRI+NjqeGG0vENG0wSwOo/Yx8sBtl5RooQOxI0k4DCXul7J+L+XzdBJeXbOkrWGEw==
Subject: Re: [Buildroot] [PATCH] package/virglrenderer: fix i915 backend
 build on 32-bit platforms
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> ++         struct drm_i915_gem_memory_class_instance *classes = (void *)(uintptr_t)mem_regions->regions;

I reduced this to the conversion from a 64-bit integer field. With
-Werror=int-to-pointer-cast, GCC rejected the original expression under
-m32 and accepted both under -m64. Going through uintptr_t fixed the
32-bit compile too. I didn't exercise i915 hardware.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
