Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36E4606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FdVjpXBX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BIDdkBe9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF0F140B7C;
	Wed, 23 Dec 2026 21:25:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fk8Oczjlekvk; Wed, 23 Dec 2026 21:25:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B42C340BBE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061149;
	b=i7U2uLFNe+ubGnqzlm6wf3SO9e1hF8a1aDCTspCa7xm1Mx+i3i2FYU/tSE13FlGpN1aD
	 GzwJ4wmxDfeBaRWdT5yp7I3fXY6E2lIth1WaKPXXWvzL2F5BALBPJ2xx4CeRK7VoNMR9T
	 5S2ibGrq58zGYPIWnfZScvbY7Bn6lzdNUWaHwXnQxu7UBx6IFoDAepLWkPR1fyyOPxuwd
	 BisrF6SjApxSrcsQh91DEK3e+6jg/JqWKIkp2GqZPT+jZohpG3Fn9m4FvnjQvY85/nQ+/
	 Si5btAfA/pIEdkh3JKX8Qq2Mx5lBr0ZARmmV8bPn7oNgB5cyb5LVeqXTK5DLrLwi1vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061149;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ApELeGEi/stw8Lv3U8kcXy3CmSBR6Iz9+nHsKjaXHr0=;
	b=f5xTWGLVn+fWD4W2YQeSOg0qQ5fCsdg9Hwva2oq50/ymRylPE+Fp75ytIo8eu/VjNiay
	 9n8toM0u6mKjqcqvu6PV3lZKl7l7gr/Bi2Ta/fckDnbtyqO7wt1yoiToiScI0O9xhZLeE
	 WM2DgAsLeuVuUtkThW7AcSQCRr7Gyo8SiJol7vpkEm3OER/xIdABHjGHCRNJGBSNrEIQe
	 GjCESYadVi9lP2qptCepU/UKSaFIQdiICmrPwxFN5UtSkuNHIwjNO2wpLdlCwwmalsapY
	 VgGi069hqlOTBj8fZ9dEWEuMqcUm8u6qE1OHDC9nd3q6l9QvrLbieUZHOO6iSIRD90g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061149;
	bh=ApELeGEi/stw8Lv3U8kcXy3CmSBR6Iz9+nHsKjaXHr0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FdVjpXBXYE+W6r2OOq0+Rn73V7NfihZ48HZEUNnlnfUaO/tHldG0xiiR7COOl78iu
	 G4G4BDRYUiYWQ2/+ExK25bAnMF9Xohr06sI5FpcyKwL3GubjTNms8+saFbBevwinRr
	 N9IDn3vZraVIDnvwo9uFL61XU6Bi6jBEdJ35rv1qQu1Iy20+4kI3o11r6BlsbDST+v
	 wYhySenJXiyd992PCyabEOdi32lYcpC5KHHf05meJwE4rrlRZWfPGRnCozQWuccPR4
	 OScfeRkpSZB+h2P1L19kDu4L7nj0o4N8pH3HQ0P3Sf72ikyG4L+mdv2ov/Zz+dvgRG
	 GntJ3Tf9bqPDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B42C340BBE;
	Wed, 23 Dec 2026 21:25:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DF903C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6419080F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pogNA1weEZHt for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:25:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DD2EA80F55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BIDdkBe9
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DD2EA80F55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTq7xpYhNkTaPgTq8xQiUl; Wed, 23 Dec 2026 22:25:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061140; bh=70jL3Vahm4Cfp9PI1vhpvi8VtzdxbatRRw3Ryuh7z1k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BIDdkBe9ZGnHRiQRygekP3JBmrk8uOAnq52BGb5O0kqXT2wlazX5nVtxgDndfwIdl
 T3mkpGBaZPl2grtRMMIq5azOPLDn21k8zf5DfxlWZ/EDdJKQH0n56BBWTAoTGVFvuh
 lebvTulcNvALTBxqtrOVRmC19Mul44IQU9aXZlPvYo4cmfldSkJBMSE9EsfKnBAvxL
 U9noVm95VSx5fYcdhhJ0V8MT6yEXuXSUj3Wl8sBi58IudXScG/GkYRwpk+r2FDL90w
 imGW+KRMsMRlsTyoClbVfj0LM1TCFpoBeHtsO2QBcf5KEQBwzY8REubbrNJTfezWMq
 7haf7ucu70oqA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20260930203741.3900469-1-thomas@devoogdt.com>
References: <20260930203741.3900469-1-thomas@devoogdt.com>
Message-ID: <179806114043.1039469.3286226197726018947@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:25:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE+5rSakwAB6z7Pn4XpNMQ4tWL6tqv1VCHOZ2LroC8pLlfPsOPDEqJlQUoFyVW7An0ihoQ8OG/FjTiBQtpwVZy2Ndmkc5iS6S4LadgbvnAWS/Y2Wqinl
 bI+s8Kc6YfclvN9zEekdaULWPiPsxx3mjfc/3eE7iPb7Vq+oH1944pGLRHdbIF2iNMT38ly7RlEDEeKYhIn7iMHNXrFc6krLh1a9mkg4q5gHHU4IPKHmnNcf
 Jp0Nu8SNi7elK82o1itschVz/y2K2fDkH9DzY1Lzvq4=
Subject: Re: [Buildroot] [PATCH] core: allow host-cmake to be built with
 ccache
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

Hi Thomas,

> +ifeq ($(BR2_CCACHE):$(BR2_CMAKE_NOCCACHE_HOST_DEPENDENCY),y:)
> +HOST_CMAKE_BOOTSTRAP_OPTS = --enable-ccache

I checked both dependency graphs with BR2_CCACHE=y using printvars. With
/usr/bin/cmake available, host-cmake depends on host-ccache and the
latter uses the system CMake. With an empty candidate list the
dependency reverses and host-cmake only depends on host-skeleton. I
checked the dependency selection without compiling a cached toolchain.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
