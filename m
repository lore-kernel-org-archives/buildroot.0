Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C21606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L+EDDErZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N6NM3M6d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92F76608B9;
	Wed, 23 Dec 2026 21:25:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4yP_Gc77IcWh; Wed, 23 Dec 2026 21:25:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9682E606FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061146;
	b=Eo46hlHvB3Nno5iJ2VlsbmEctLYkQokPAT9glFcW8dCR/EgnuMqMw3/6a7EIjt/SC4gn
	 B7FrelOju9QbsFcYnEhPQF1EzCK/eGl8ZXdfmfShP6PVoXKcWqYRIh8Gh4CJ4myGGCWWn
	 N+KZUW0mzUOioSoOFoErrTxWReJOIPdq2v3vcG2uxuMi9q1CMG/Sx9b+p6A5tAsOL5b31
	 kVSnXkyN4yOQArx9yhVbWbYJ9uS9EZMJA9MQ4RXd5ffMV0iYoZpPvipCMvfxrgfQoPkdk
	 Rs5WhuxeML4NVJmxMmdmVpcHyWnZJkXry0zyHrYaw8aUEjb9Drt0Wk1yleXPy0edb6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=c4abjpzXW2iDwAZ56RO1UZBviM6iOIVC6jhzN8goVNw=;
	b=Hqimju+aJJUYWbMjGYROSyUo0jx4942MntcQXiz95obuhIGbdM8U3HWWgrR6Ae5jnilr
	 CNoACGqqS9s7ANjBD/B9KpapDToRGAsypMWKQIIyP11blpz2nvgMfitHnTr92Z6mk22mj
	 hz1yU0q/ZDp6cMtI+1tbKEXs9fq0d/T1aBx1VHx6xJwUu2fjvqmH/3iDwvUAHIacFWDH4
	 D3ptGvEQ7iQcMDkAp5teDo7A5TqB37zKXh7eEBgJwyFDOajZgrCRkYVXjXSU65FJnFFVD
	 C8aKl2dg+Yh2gFAk0yWD/ngHv7tP/yw+yg6Dx3gb8EFiN/N85LbO92OIz/wXAiqIUxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061146;
	bh=c4abjpzXW2iDwAZ56RO1UZBviM6iOIVC6jhzN8goVNw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L+EDDErZn8Bto9BuzI1ZM0lRVZXpSSFLRR1IGBizvhg5pc6f+2PVthnHv3X92lwye
	 A7HMN9xlsAic15jJAiMoQSaMKiqtlVKxSC4jEoljPZAdvFKw/MnXObpPH6P+0Ykryi
	 X8JVWnSLIWW5HQK/b38Zkf5BfsV7+ngtwD1U4J/QK7dHtzC4drs8u4/lZv/8T6k4EQ
	 9DQ/8rPZLtxoDBT50knPE347DFFOPVS2v70yXyYjtmSUBpG8tas8K/A0wLbWmQ5n/v
	 Grf2fyw5i8K69forjyXu/LTgBK14pj2S+IKNG4jZLccJsaY0mPT0qlIrLvFAwwGgJm
	 vF4OGgqygLnNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9682E606FD;
	Wed, 23 Dec 2026 21:25:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 694DB3F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 57D0740B71
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L-OR7IBF_LOp for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:25:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A8DBA40B6F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=N6NM3M6d
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A8DBA40B6F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTq7xpYhNkTaPgTq7xQiUf; Wed, 23 Dec 2026 22:25:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061139; bh=AgwQOk3PAraSerFou8seKe9pckgb+L7LAleHzBFISWY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=N6NM3M6dmkF+5FIHSZ51si1wh37ufEuAO8/kprs16T1zt7PoBIQFrz4m/69Eps8Lm
 7j5DxiNpULuIs2drpDceNFl3Fm3I3mWCkr3y297EE7GWGj2pg/zl/4w91BqyyjMg3X
 QmJj+lS8fDhWsnLS6fyVCZN9XaCbl098Sns1a8CwPfgpDhBO/FT6+lWhMbkpt/QMwu
 7eikJCKtfCcmiixSVUJ9Djj6wMwO2DPOvHXVntuMv1TBlJ3ZOuiQRBfBQRwNAg/1Wc
 E41nPV1/lW1AN4D6Sk9kxWXtmQp/VhqH3D4gc+hIcBXxoAcNwaJNiz7jYtVD9lVYpd
 2PH+1xzWgu4rA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Richard Vodden <richard@vodden.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20260925145521.54655-3-richard@vodden.com>
References: <20260925145521.54655-1-richard@vodden.com>
 <20260925145521.54655-3-richard@vodden.com>
Message-ID: <179806113970.1039469.5616553849297909859@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:25:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJz4N2sKwqgOKqzuZZ0rWc3KHl359huREd0uGuxTdKpcRvJepBVDTMoH2za6ao1pPY4BqJTYZ1aufH2mcrvWrcXo87uo0hahV8FGnd1MZkP2PwYtOGmu
 Q68FJkQtBUEBakHI27+CxcI2JYbDA4Ii2pCFXvUMeTfX5MjxMAzSH/asc4O/cQAML3u7BSp+WTX3hMo44knQQ2INIHaHmHQhpEDhOO1JLddMN10i6ST5dS2n
 dXFwRQ6+zxAVzWT7r2CiZBwY524uSbHaK9VCCxGJvgE=
Subject: Re: [Buildroot] [PATCH RESEND 2/2] DEVELOPERS: add Richard Vodden
 for boot/opensbi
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

> +N:	Richard Vodden <richard@vodden.com>
> +F:	boot/opensbi/

I ran utils/get-developers -f boot/opensbi/opensbi.mk. It now lists you
alongside Alistair Francis, so this covers the intended directory.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
