Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1778606A33C
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JFCaig4g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nTDiaGw1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9344B40B49;
	Wed, 23 Dec 2026 08:55:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UK33CwRuFZa3; Wed, 23 Dec 2026 08:55:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4FC6340B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016135;
	b=Gr+iAnhjPcBeoLuDvJnhb3+e9yJiHo33HIu/zm/4Gqql2XW7dTfekWJt5xACUgmXhY5g
	 kEpX93TMkfkHYvLW/c9Ikntz847aXIc9yypqhekKstf5IYpQV+rDcbh+sHorqhLl7fpXo
	 3FMD5DGfajfM2HhwZghYlVkaxLcdepCOpnkJ1ra/WWxqYboUtnvaHFLUbOnToEBkwb3Sc
	 1GLyw3xsq40qSXyLZX87MdDBep30CrLUrWVDqo3gH/SSSX/we3yFAauLgfc3D/6TKkvue
	 bFn55RceRVUXoEB0LQlRN7touckAUiCixskHUjSSXWg63CdnWGYWp16MaXHP9kCUeag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XQIlGkeL3LhsQZ+1HcCAnWALFBTMF/oYgozDv2TVkqI=;
	b=I4uAeU1ZOyby34u0rqKgWiZbW7VtzysFhAvZKYQLBtizadEd+HqgNmO/tu9qb5vbncUo
	 uUKPVtqX61uOT/AqpvoLoGjEnmSGZoBMcRrB8t9UTi8ahPXWInzMfCvl/yCr/MJlxHP/i
	 EPsncXRCyjk0zsd7tB0o0FnWNp9NiWZ9AKaWCDKGSsyhVMIMWC60qKU3J2kttTlTvf2J0
	 1mSfpdlAcC1xQCnmYMv2fr4KrA/mcMooFAhxTPFOyYDb83BPWTM+Sq3RFjduLkS/u9o43
	 DbbZkBUiRgErBiTEpAnoiRYoOOqUK4nA1xb+dUypB/ieJzMLj0G53VAIv96sRSE+QZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nTDiaGw1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016135;
	bh=XQIlGkeL3LhsQZ+1HcCAnWALFBTMF/oYgozDv2TVkqI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JFCaig4gTBlaQ47uF1cxD9moz/X8gbXm8rDVU8Fwqw2WTNh5lV8dOsytT+0UAq6h4
	 hnmFOwyAq9f147cYbirfaG2VqhztqaHyVhvbO0Y7PVLW6WI1BP4wnG3hLvnX68hsTm
	 ZLZq1gSfTx7R2VtAweV8TFkOwYNR1FXOaLc0+nt65NCC7bIQ6OuB0iRJlaVNhpyKVs
	 jSAJ33tFR4ZQrCJbEcicycp1bbHC1lNQsxK0a8MUzR2moILzJ3giwNxSLyXffpjmKj
	 HKFWp7RsYTKYle52fIntf5vB0iUFaOfjGmyTPjYaLT0R0whTtneSZgtC9GLu4Y68Ij
	 s8kn4xmF12cEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FC6340B2C;
	Wed, 23 Dec 2026 08:55:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C43A922B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A880B40B1C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ogYN1oTDaszW for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C9A5F40B0F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nTDiaGw1
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C9A5F40B0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8Bx4Wq96VShgI8Bxh8IF; Wed, 23 Dec 2026 09:55:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016131; bh=YVlfszvjqMyYUbtcw+lYUYWSKMsSu95jKrK0XorWyXc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=nTDiaGw1A9JRjen7oit1Cr6uoe7GrfrIiuYIO1ypP7yD29mr0QMndu0F6KRGM9QQN
 5JXFpacIRQWAN5KIU5ANY2zpyQgjG/l2Ft+UoMTWi8/ETpR25rR5Ij8LB6yVfeD4Q+
 t4N93uSzWkTHkJLQMT1qMeTJZh4pveEI5JxmekNMvtmjzY6Vn+QSnTpr5kAaeucUcW
 XKEWGasGEULtdKfrF/TiusGcYAbZEG1SjXkehQ7v0H4ep5gE02vdcJEJTUuR5nNUiG
 0YpjAL6GEP7xfUe+ckgV/vhQVKMTfwH3d+wXpTPwhzHpdGr0tzw48pKUoHFp2+f0a9
 noTPHG3nv1w5w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ben.wolsieffer@hefring.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:30 +0100
Message-ID: <179801602237.3730859.10077794690496969609@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260602212947.3669877-2-ben.wolsieffer@hefring.com>
References: <20260602212947.3669877-2-ben.wolsieffer@hefring.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfC1sGH7NqcGcDse+FQBZV44GFrBb/Bo5cqJt27j3/vzAaVnCaMZvz2V9n0D/djjFvG5qMqWi94RCuKX/nn2o0IjDiqjkHcb1klpf9HI/UZU/PjVRd8sx
 ZhyUmY3DVEZQNC2VBR9upReZ1flZhj6TN/4su3P8qpOYUwiWtsUZVen0hrW2p6A55K9Fcs+dUw1NB8EfM3GmSPZKRlSUCcELXnEZRRJF42uPjyV65oCu9891
 BVASfkV4MQwVNAg+k7BHOwWa4chdtRoyIIf6w4DZy84=
Subject: Re: [Buildroot] [PATCH] package/pkg-meson.mk: pass debug and
 optimization options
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

> +		-Ddebug=$(if $(BR2_ENABLE_DEBUG),true,false) \
> +		-Doptimization=$(PKG_MESON_OPTIMIZATION) \

I checked the target optimization variable with printvars. It resolved
to g for BR2_OPTIMIZE_G, s for BR2_OPTIMIZE_S and 2 for the default
configuration. Separating this from runtime debug makes sense.

> +# Closest approximation supported by Meson
> +PKG_MESON_OPTIMIZATION = 3

Could you also mention in the commit log that BR2_OPTIMIZE_FAST maps to
Meson level 3 and that the Buildroot flags still come through the cross
file? This would make it easier to understand why the two settings can
differ.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
