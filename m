Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1B1606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C6P7KYDc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QhEZ8Jab
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB7A080FFF;
	Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fo00fpOskWTc; Wed, 23 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1594680F90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035052;
	b=ne7bvgypUokdQwOL6KbRvZsYuFma5DqNwjIOLd0UH9LnHXYGwHbDXwFKXOQZpAPR2FWq
	 HhSt8OipcUrhpD51koMij6VHGvejem0mDHvgfLG3c9+XcqVGrhAB/TGWq4D5ltD51Ikin
	 x8xzsLL+7WPnADjW8hwDrK4EKLaiKml1VwL+o6CWsrM/I37A+UYcLmNsEcn1tlt89CR+r
	 qJuUJ/GlWUjTRgMOSjlMksQA0lYRDAtlVTSs1PnC56Kjnw0tBeqIw/19EaYGgWM9yS7fg
	 SvUNC2vj93CXrNAdS0FRySy7yXhcsoHD0NDbOHJWY2XQ04dtE1kYRWTB5L0V0HjnELw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dQPxS9gNnfPgQWizWpt5OY+nCjr5WnDmmZPbrt6BvCc=;
	b=rfI3oNTrRJVnlTjW9ni1fyLz5GZRV7s1QurzAptvw8hRmEB/4ixAPgGA6Y1AseF/i2n1
	 NdBcAbT9XBzZ92iYbxD9DSB43NIx8BjnWBoDgH7M7Qnlckyt8Kgose3P4xpEyIOOfvWZH
	 62DrkwXJp0AD9AeQcEEQ++nuxnGVaZLcHxR4HPk2P84WtgGlUz/GvLVeY5mnyyO7mSuG6
	 slEra3/UKbZYcyqmX6X7v9ARsOykoElWd+FzZZGg2n/FWn2GfvAVAbBxO+plLS6XnQIro
	 rU8RVeHrVqkBtLUBev+Rn+wqv13I+zn3JX3qaFpg4A9f4Ick/wKiGk7st/D6TaRhTyA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035052;
	bh=dQPxS9gNnfPgQWizWpt5OY+nCjr5WnDmmZPbrt6BvCc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C6P7KYDcZDr2HWFivtsMdX4LhyHWybisSi91SUMG1FmPiGx+CuN5+Xm/Ait5y1FQH
	 mHkkmBfSlqGyC8Yv+ADk26+EftRGBf6ugM4UIyc8XPjJRTnDfC98L6D6gz7BdSj8+s
	 xilwZwmfCmoSEdc2V3ku/nCsb/2xCCzsfSqGKpILozNVGhshzk0zMqCvboC/JK4x14
	 PoiL9kKEtVdNxMb/0ZRLfXG8fXN4TWSml8Rx3o9Ts0yVFvrJSHNykltRmDwTZq6uhT
	 fgIVGnIwmsWEUKFXmZXwa1K6ITP3pOSDnzc6nb+TauxTcw8hBS9QNzr5ntOupV2SS2
	 3Q3d/3agcqhKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1594680F90;
	Wed, 23 Dec 2026 14:10:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 534B3D3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 50D8D40B0A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FzP198rSi-AG for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E9E740B10
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QhEZ8Jab
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6E9E740B10
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:49 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3IxWkVEV5J9gN3JxGkdm; Wed, 23 Dec 2026 15:10:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035049; bh=xXAoTi5Yg51lDt13o+XWH3kS8oZpS4VtuhdTrBL74uI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QhEZ8JabhBSzR8YWmm5+43WBzo0Z1tZDhGiqrygSR/DnR6PQuWzHnhp0tgmsYLtyF
 Qm/oxfSoV8egDa70uGxW5GRWUiz+VGRsCJ5kOIrC4EDQTINFKp3kKEbCRtVnZ9nhRn
 ZmzpeXXHfNflM4jhmOtXcAQsAm/N2cotN6NyP/bY0MJAMMCsgjn7zDGaJiIkpamKGQ
 ooVPBiZuqbju4i3UHH9GcZbmRk5F5WeehZ8tDisRzBghRWW/lyUbQIs8/s3W2tRz3U
 /AVdWbCyqX0ygvWrU9ZAt0enB3X/wmZKDUCvAPT2TUzU7Dhn4xSYaQ6AkN9DCxKScJ
 AA5pIKpWr8soA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Matthew Weber <matt@thewebers.ws>
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com,
 yann.morin.1998@free.fr
Date: Wed, 23 Dec 2026 15:10:48 +0100
Message-ID: <20261223141048.3536676-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260909123925.29971-4-matt@thewebers.ws>
References: <20260909123925.29971-1-matt@thewebers.ws>
 <20260909123925.29971-4-matt@thewebers.ws>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD5797u2wJ/G7CfhfcauGyhiGUJEx0+5bNTOMu5ZvyJ8CsVv1Fjox+YJ34m+fuF6IzFhCWNK+GlSpwCnvp0sFtWlxPZNCMXby3dUOjXS1DvSxPEaHgG6
 zoCGJODtLm01xo4nMtp6qUSUNoYBfpSiyVzE4gTPA7P+iXE61je+bRrGpfmqQZn7Kh9aG4cknBity09gyZ5Mu00DOu9IEGPStnt/x3N7XYLs4fB8Uy0Mofy0
 e4IW7E9rNyEm5PYEAj8T0gO6qsMsbVaasSOzm3xl/3ceuhXJTBkcnYb/WwjZsgxPEEeYlmYW4HFkXJ8AZ/IV8KghHo7FGKXQihFDQ1xTe3M=
Subject: Re: [Buildroot] [PATCH 4/4] support/scripts/check-host-bins: allow
 musl libc names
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

Hi Matthew,

> +        libc.so*|libm.so*|libstdc++.so*|libpthread.so*|libgcc_s.so*|libdl.so*|ld-*|libgomp.so*|libcrypt.so*|libatomic.so*|librt.so*|libutil.so*|libresolv.so*|libc.musl*)

I built a small shared object with a DT_NEEDED entry for
libc.musl-x86_64.so.1 and verified with readelf that the entry was
present. With the series applied, check-host-bins accepted it without a
copy of the C library in HOST_DIR/lib. This was a synthetic test on a
glibc host.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
