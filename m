Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1E3606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L2BQ7qHK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P0sJCW3+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C89A810A2;
	Wed, 23 Dec 2026 22:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7sLUL7XTMgbI; Wed, 23 Dec 2026 22:57:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3750D80E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066651;
	b=VubKRUAD+9RgHMgoYwqC//7plixhA5EQSr8M6iGQgAUSeAAR8rmapA9VldhfFZDwscd1
	 SbW/wDkGDBzUaiOLoUaMqPg8K1Y5iYVcA1OUmWnOXTS9fWXkqITIbToAobxdlM3W3w4S3
	 qtG0PkP+P6KxuWcaGBprwrwwQQ558jqbwAQ6gyZIdcu82PJJoReg9bo1iA6fmgwWfoaxE
	 BOcpjpMBLceJB6NAbCYuIe5uu5FwUmRZteJJuL95KL8TlKU2vcSJesvK3gIJsu8YCt10K
	 zE5u1NTNAFiPkoFahyMRrNiOPtKpL09oZUEWxCy0979kcefN9xEZrkfW1UtpFr7WLtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066651;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2LvDmEFHvu/EdhLHYvBlQSdM8XDGF2CWZut5dFg+rCU=;
	b=QZZ42HOkHvFMUzAfrH/4PZBNaB+l1Ppdj1myNwAqvpKJwVhjR105T9Ric4P2JdmJNdOs
	 uIvzlEe3KeCGGLyN0pX3NAf7yj6KjmC34uI81e7rwZhpbit5q1qyNJ2cHgoS7CmZ88yw3
	 LGJeHbWIrf2YfI3KN32zfDKUCUdrpR7y9JdNoz9VlivwKX2ohqQpCQ/uFbtWoflokEzHJ
	 l4gGF5Tk6IrvnwxHKgXIptUS0vcl3GoYvI2FrB2JqfMOSKG+wjZGcbiNf0nhidzl1a8an
	 TJckC+7oBkCCKNDJ1N2HEeOZXgKG0RNXrX6EvJsoANMU9FaaN3zoq3fPIvUSusdvhgw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066651;
	bh=2LvDmEFHvu/EdhLHYvBlQSdM8XDGF2CWZut5dFg+rCU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L2BQ7qHKccWDd6ufk8ro+92wCnOb3nrfecipQT6JBW4vpcQcY6WG6JGMxD1IlNN8b
	 BXo/pqG0P1aE096f+FBmDSEcMRD9vF+UgeqSebNLXLJeOk/xaVIXhTVNqsl17aSViC
	 giEatw8teEs2vuBlcT17O3XZ8gxeNpp658DKjWsLMQ9uINQL4XAMx9QhaIZVDe55mm
	 qATQXiR39UMzRvO0XA5WN+SV+wwAi9asrIFheA65i1IpTmAa8SAKhlqSq9Qw1KwbB+
	 C/mkR5Lgx20xrNrZUeBniY+JoqXX/NmSjCP+V3AbjQfxY6GbxRtkzBKgN6Ag3K1PvQ
	 +EGXxbYR9DnDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3750D80E0F;
	Wed, 23 Dec 2026 22:57:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A67111A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8BC9740124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fV5KaeaDMUqd for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 71C7E4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=P0sJCW3+
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71C7E4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVGnxShTqFSE1gVGoxPwUA; Wed, 23 Dec 2026 23:57:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066638; bh=fSjte00AEzKY2HcXt3kojDK2mUX2j6oe92yLteNrW80=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=P0sJCW3+XVgqOyaM/QjAH20rSPJrsU8ssnBgEowLGkY07q6byJaR+bCdY821wrHz7
 75ZnpJ5sx3ypWL41MppwtBMb/6tcm7oENDfo1GyJOvZZ1/lKuKXRY/e9ywr8kFBf/Z
 h+HV7EwnUQ7yQqWTIdQtApuoZ9SO1t8CGemBQbRl6M8v6txKff+IdOopW2E3szHX4/
 PfA4OSkyTsz74yeeHDLS1JcX12o5ySxXCsulCQrsvhEWWVDeK3Le5e8/1VgsER8d/s
 +CB0L++SA+St6tIULbFKnG+/JO2aB9kXda5le8cTzNSqky9mqeDeeY7n4xUndBm7V8
 9RULD+fwaO+Jw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <69f8ee0c0869514db4fde819edd063d8a7913957.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <69f8ee0c0869514db4fde819edd063d8a7913957.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806663834.962175.9956509286408871428@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFln1yc8Ow7ehikyx1B3HBoNsdaOl8HkaKRTZbJOxJ9tq5/YptLIjVJ818UrJp+dQpIv/knBB7IIEHlBkk1IQRcQVEA3ckH9y+aej0uJ6Eh3/siIhbLQ
 EdzEjKp08QHpZ4QKUk06mb3tXcftFWIRPS5AYzAkJxcztKt+1dGEnV+7BI+zjn17cGv8zsaqSMG4Yn8/HWKCA5q0m5KEjA7gnhlsnXWJrlszVONvGReZjEVO
 3IQWH2LYihqOabQrPTuZEzrAYfIks3cukXv955dJfsQ=
Subject: Re: [Buildroot] [PATCH 16/29 v2] utils/check-symbols: allow
 ignoring some defined-but-unused symbols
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +    parser.add_argument('--strict', action='store_true',
> +                        help='include ignored lines in warnings')

I ran python3 -m pytest -q utils/checksymbolslib in the reference
container. All 128 tests passed, including the ignore handling and the
checks for invalid annotations. Keeping the strict mode makes the
ignored definitions auditable.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
