Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E19B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n8j7ierc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DB1H9RaL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BE5940B2C;
	Thu, 24 Dec 2026 14:04:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDeRbprGEjZY; Thu, 24 Dec 2026 14:03:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ED28240689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121039;
	b=g4Ij1F5KpAavlK5p7JktFXEbp7Wbi7xaEm9vNadC2tcv9XAN9lnzcQLbHnAcC6sNb/u4
	 If58KhC4DsVPZFT5Thb8pOvGgXxvcgPWTEG7Bs179eE4altbPI19kAAirOuocNARv2dVB
	 XQJ24I8uGiuLeUSZJYs9+DMJ3nS3an3dyZoO7jbuF/0VfIiI1fbayi/X/jO8zrx4itQxl
	 DHZ3UpL2ad/FQTydRX/JaPAGeAAPQJFMWAKVmdn3LozttdMefAm4zRG77XAJ7oyH01yqW
	 DIfNrR1qejfqfjjyEuzq8GhLeDASAbuZZJjI1XW62nrQhX7jBn8QScXHRJjpyV4NDnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=beyGWLV5NT5GMLfj4jWzzgy9PMTcBdYnMVjcr1sUGm0=;
	b=GH5mxUBEn83Gf2E6+PfC99aAe4R3Q7tkHu82eTHvmj6TL6ythZkBXDM7H/ZJ/FHwxHdo
	 mZB7L6NvCTLtNiJuApD8ZYaqe/jZCKMzdZUzY0andq7BilJ5IHRcE7OQT2vGuIhJjz7HS
	 3OffTNpgRhouq+TDQYzl5KIPCoXG/Grh9vmmueA2Z5asfyaQYEi+s8GdM8nj488PMQC5J
	 VV5ChYL6O42MdelmMDRilr4BW5KZtVqXrBNSeeCJq1ASRBrC/mF0uAZvB563qH3fxZqIW
	 49xNwAduQtBZ0kzAOXK/mk2aA98aJMra+/RESpvOFT+8D+volHsJci3AllyE4NOuKsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121039;
	bh=beyGWLV5NT5GMLfj4jWzzgy9PMTcBdYnMVjcr1sUGm0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n8j7iercwWkXl0wCrg1lQw2zzPiX6KTpOhrEhLGAy9CnWavCRaabF24k4r279iaoZ
	 237IIR8WBiDaC65UTeyW1R8WdvH5erL3VdkU/BruFRmyFRRXXwj2gMemaWjHpJGeP/
	 9RR9HzSjP2L2GDzNGmauwAoSbu927eDogyX/TtPfwFz+6ofv+0+RqeCjXCu0/xbXvw
	 Dl4ntfu8SUmd+g0pANYSCxqTqQJhAKAZ+5JzLv0j9WclKVBN+ukO7EC49thEeCWauG
	 MpVNU2H1SRrRFyUV+ssoU1B2RkEbQA5IWZiIueBHp034ljwwprTbfoDL8B5dS2AJK1
	 rzQ3LBYzFJOew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED28240689;
	Thu, 24 Dec 2026 14:03:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 56470BEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4819C405F8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xNxTGOBHNE-5 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4FADE403FB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=DB1H9RaL
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4FADE403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQ6xQ44uFTWRgjQ6xAqy1; Thu, 24 Dec 2026 15:03:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121030; bh=RyRT5p5pVMZlX9/IlhA+hR3FmRFXNpRYWHXbUf0WKJ0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=DB1H9RaLOAEWi2th186dWLy8/ha/eRM31Ip+XQWPOTt0F8DTPxV3xGymfPCpR3q27
 +liLDxOlFc0QBhKs1JYGzX20YHgYFvFPDaDGkBULG7HPiRzlcrFoZX2VAkq+F1QsC+
 973ZP4CbK56tQV+B2qRsKTEciL2xHvow1pMWJO9d/4YkUrHXgX6WTJF0Sb0YSl1m6A
 zrgS1COQ5FuLzAerP5n7hdcRsmOh9/RJZyqYMH715GDRGuNgd4iUHc3YD9ZVbiOEjn
 3zQnohJsPDvSMOUFibFBzpSA7PI5Cs0FenwSD9nhydMQajtcTNqwCcU31ffzXZHn2c
 lwIJb5zeDaR8w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Brandon Maier <brandon.maier@collins.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240827-package-dirclean-rdep-v1-1-d5e4f79a4241@collins.com>
References: <20240827-package-dirclean-rdep-v1-0-d5e4f79a4241@collins.com>
 <20240827-package-dirclean-rdep-v1-1-d5e4f79a4241@collins.com>
Message-ID: <179812103049.3799525.2122370592050356913@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:03:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHUulaS9CvpsIrcZApt/S/v6hF79vbl65x5iDkQYexywvye4BECYe/6NFE+wgi4jgulUf9KEK7kP8KkfkVnfkUMN2qrwWO7h2NBX46Atm49DqqMjACLa
 1/lL0pMxxwD7LLGRS7cGvCF0Pup8p/NgEGmz/OthXd/IHv3+Yd6cDoZY7stfIjw9giPeotx5VNsoRXWyQEdECtTeENbfVVOmAhQ+5Lt19T+KFrLhdBG2eQAk
 hG/WK1wuKDo7l5cciBr2Wa1+dvoXbsx3XI0x2byrfTg=
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-generic.mk: add
 '<pkg>-dirclean-rdepends' command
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

Hi Brandon,

> +		rm -Rf $($(call UPPERCASE,$(rdep))_BUILDDIR)$(sep))

I compared the two dry runs for berkeleydb. The new target removes only
berkeleydb-5.3.28/build_unix, leaving the stamps in the parent
directory. That can leave make thinking the missing build is up to date.
On current master we can fix this when applying by replacing this line
with

    		rm -Rf $($(call UPPERCASE,$(rdep))_DIR)$(sep))

With that change the dry run matches berkeleydb-dirclean. For libzlib it
also lists libpng and the virtual zlib package in my configuration.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
