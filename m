Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077C4606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O9vXCv6D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kK7JbzSP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D669D403DE;
	Wed, 23 Dec 2026 22:58:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iXsmyKzZaL13; Wed, 23 Dec 2026 22:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D292340C21
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066688;
	b=eJ7lTb/IU4Yy+qUdDcqvO9IvLF+bgc1QsPthMgWjehPLcknBxrTIng2CYFFxoMeik9vd
	 TIfGjvW1iVy8ptfO0dzPHyX6ppJYB1Pg9QrK/c3FVaNQKdkqyEuwxgirlTwUfrGGBQtz5
	 nkREIYn7p2bC/ZvhWt5Hu0fVxi2yiDNuqvzAzUjB9/HvYSZG9tbs/XlX/i9CzOXRbsFG5
	 +MxSlHOYEmnFEO/3rj34VNMpCcJbxEs69iMjf7HkaD77UnfzdKeknA5Cc7+OvvKNuJuDa
	 0trgrg7kGNC5ArltAS49hogSNhgb49Mudo61MFntLGCrjOKGjDZ8fUDFuZaECQ0napQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hgR0oxqihdFh5Xn/O8gsC8Gly7IWFTGN8N25Ko+pKu8=;
	b=bgeh4c5FP/9cVCuqJ49LHQAthg1oSKVmCWlI9YYN/LxlCm41svzwMbnRXyEV0R/H4jub
	 5UufavnmuD87gScxGlAg1YFVpjzWkj5bFYYkf3bN47RpIBRzl3o/Cqk/NL2i3Rrf4z2cj
	 CsF0S455GUQzrLY8+sPYBYweA8szhae08gVeZotXV+Ag4jlNuxCAa3MYSW7jputKdDGzq
	 kCEdD49PsngmQ5rdnRH03bTw6+aw2A4BYwb/0BOjD/2C1m09BVB2joBOCMEhQwb9gWGf6
	 vP+oxZ88U04Pnbsyni42X+Bmae/uik7Z/r1f+enxif0qUk47OManmvjwg83SQHM5olQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066687;
	bh=hgR0oxqihdFh5Xn/O8gsC8Gly7IWFTGN8N25Ko+pKu8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O9vXCv6DvWe5ncNs4KMyWb8Rdan+o5ud/nvNADJvO2meVDCTKgA+EXKC4ijFT4pzC
	 ElDtCgfJM6/2wfKWQf+DzOrz8KZlj26Egjy5czwoczhrjDg3wx1WzfoVyZem0hClwt
	 /5fBX/+1NvMDJEqHn1LTKDbC1hsTiIfnlV3ZZ9c8X2eCgAzeJw26nIF274CKCOlqNq
	 e6cQZMANLo8+cFkv6JiuSlT0Ed6zO+gEEgKDpBb4/ZC0iSs6EGtWVLZwsBRRbRd4MI
	 OWB5z2CPx1VcgcS+1DcNhjjfYfMYblPypw771ksE/m6VTi6K8q0y/l/MJZmo/9b+Gw
	 L7FFuvdiRhWEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D292340C21;
	Wed, 23 Dec 2026 22:58:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C69F06C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B8F3E40124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jXoAxlfhNul for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E59AC4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kK7JbzSP
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E59AC4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:01 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHUxShgLFSE1gVHVxPwag; Wed, 23 Dec 2026 23:58:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066681; bh=Q/FWNY/0oMYuEV3XCkhAc4NffEZqCx2rARSRUiEmg+g=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kK7JbzSPMUV0mpzq2Uo42kndaDwqdpSSf36jKqQ1V95JyJk5PHnKQ+y9dUp2PVJvl
 X2yu/ojSFsQfdnZUO1WtRZjgRjqCOFzB6hmapsNrarizQDqp1v+yQ9vEysY2jqaKSj
 7Owo3CxvV/lHgVc0t+15ZgzN4s97FA0s9pJx1+UUOBrKN16olAH4Fm5G/hrxffqOq3
 NwisHoIclx4qO2JDe2dZoSJJy7DKAt36ivWxu/jyjFvXt/Qyefn1+HGDHz4Go8gI5a
 oswruEhkG84PlX3Xvloj53lMio4pcFjU/kDmWTpGVPBSehziasx3Fdp+Ai+JXpTWaz
 HW/NdMd6kSM3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <4bd661190adafb817504a3cdc8e416aaa5dd9505.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <4bd661190adafb817504a3cdc8e416aaa5dd9505.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806668154.962175.12243727083349855059@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGi5up54q6szGIdyAQx2AccjioRLHn8GHO9e1HdRowWxNuS188ZLmBbr2Clv7IEHypoYnjk0ZwooWuyFLJReHRGfTQYem3TeBYqx3EMjptQS0AIPZ5ll
 ajCdybU2lK6VMucVUxxb1HLwm2RRiYRJa1yUOo8X/6QF2sCXvqwU/geXd9/dsryPO4OQsjL7SxDhA/z5x6i7VqxJNM4AKz8x9CsitcEkHJTdf0UK+CrFepCl
 exoRn1HJ12TRe5nA1Gy7ab4vzRcgFfcRfkJmI+8yUUM=
Subject: Re: [Buildroot] [PATCH 27/29 v2] package/sdcc: add option for the
 device lib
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

> +define HOST_SDCC_DEV_LIB_CLEAN
> +	rm -rf $(HOST_DIR)/share/sdcc/lib/src
> +	find $(HOST_DIR)/share/sdcc/include $(HOST_DIR)/share/sdcc/lib \
> +		-depth -type d -empty -delete

After installation I checked that share/sdcc/lib/src was gone and that
the MCS51 libraries were still there. I linked a minimal program using
the installed compiler and built fx2lafw against the same installation.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
