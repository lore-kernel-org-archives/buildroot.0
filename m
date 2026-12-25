Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC1C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gu1FSOcj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y91WbUuZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3C5F404EB;
	Fri, 25 Dec 2026 11:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x1T26Psd70Ex; Fri, 25 Dec 2026 11:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 657AE40467
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798196889;
	b=Wl980SdaEkPYFsN/nR4inrfHRAR6ZpwhyegzkrdJdTjxun+3ceUG9pDfeZtPGMWGv1en
	 FxdDq4SP2oOl/lLdGaGqUr7sHXyqiqTWPQKKRqZaoNjSaSYcIcgKWvOZaIgzfESh76ZH4
	 szmKIfoO9kiTTc0zzZqtihyCxUEa1+mwtl3aJfFyxIBsZXkSl3swkuYgP2L2UMIpK5GYC
	 3MgbZrNqvqsjlOgAGuM9b3Cm5UDltltMdITK2m8JuvUYj4Kkd25C/eBrKoQOpboZe431P
	 CuDHEsEw9UCfFI+f3KS6xOssJg5JqQ0o8iJJsWuP0OdqGWXrnGRDScyeubnCo6QdNWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196889;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Afbar/CecGb6nmZoUtcRqDSAQQpU9f3BERI+qZs5yXc=;
	b=PZbag9ALUQUAVsknKLsT/a26nta3nkNF9anN5fO1saCRjzEmY/Qju86XB8mXy+GrKNJy
	 fdbqEuZxJFFxD8XsyC2iEtbos48uv1YE2xab7+KyxMBm5opP1SL5k10gZeIPhJReX2DqG
	 mGGMe6U50gowYQ9UyH7ikBXPL1jKkctV/a/r2Hy4KbzclfSkIKMS3ZPI9S6TM2rvOkGDV
	 PlOuLdXR5XZFpffMIM6/OiomIenZ4jCmRxeaSfnOJcSdJKfl1U0JVio049Pf3aljrE7vt
	 2siD+xEcMZ+ZymuFdVDwlPNtZipFQy7S9dgipxbSOG/mo+KLKqmY6PBHKbjD11NxKGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798196889;
	bh=Afbar/CecGb6nmZoUtcRqDSAQQpU9f3BERI+qZs5yXc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gu1FSOcjKSDKpjGZIDTSThYQhHUPoFgfFK2qajlhxNHqTHj7Kncylzd05WU6aFeKw
	 fDpocTTkfqsSUxoZkvrymoeezQEiAdobdEhkAXdBHFhWvuq75C2Ib9fezf+APxYVSN
	 AtQcWc0nK4gF2xBM1Cs4+LSXkfGhZk1RWkKliw0C3X4YphvX1phIphrJmud2lQwZkn
	 ZDeiwyXfdoWSZgccFN/Gt2RipTHpGdqKLJohM3jyowG+S+D56Kq7ndMWlzgNmCABl+
	 RfVX8vkb/RMDlaONhR8DqBTumn2TECblebWbeAkNHgy5st3HyrMt0+FA87+1RsxsVt
	 OqPMn8HJK3OpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 657AE40467;
	Fri, 25 Dec 2026 11:08:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BA703A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21E2380A54
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RANhAUpd2lWF for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5206280AEA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y91WbUuZ
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5206280AEA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h39VxwAkyct6mh39WxErp7; Fri, 25 Dec 2026 12:08:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798196882; bh=UcAzuDBx11mwL/J4SG+i3CzM8MyeQi8OZTrvT5VtmAM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Y91WbUuZTEARcXpf3blVV+ZsjXtGuBaytwbrOBBI9fiJHoFVic2MWCIHqH9OUQvkr
 AR6zaSkaFGCs5M1jDzyQrl3C0A8lbnxK3FAwqdYkVrhOEz72jmJsU/9RoJ5ZeWdCJu
 B38ZtCOcaxQ43aQUrl3yuDy4uXhPAR1k70/geyd6l/ifHpP1DtIep+hMDCRtGm1/tJ
 +WlBdgd7GM3zm7QYIMgOD6NUGoEfSFgiSc9ZvVucyTJZmrL2xG4DuXkPukKPx36ogt
 tHnBI8AoZZgQtPrMNXV+0hA5WkJylBTLSXg2Pyo11aLDOyeQsFT7xptM/XWYM1rdWE
 33OlPYiM18RDA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bram Vlerick <bram.vlerick@openpixelsystems.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org
Date: Fri, 25 Dec 2026 12:07:49 +0100
Message-ID: <179819686951.2501686.5754272057519774450@benettiengineering.com>
In-Reply-To: <ayvJazAtIUhnaw8P@windsurf>
References: <20260616-package-kernel-hardening-checker-v1-1-f12e90749b0f@openpixelsystems.org>
 <20261223110934.1742780-1-giulio.benetti@benettiengineering.com>
 <ayvJazAtIUhnaw8P@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJfT834nI42nvAh/oM6TvN254UYkO1Us+Fsls55SPH5Mt0K1S0kesGxw3m1OfvfAT8MF2xXtYiSHd1Xzp8PJqWIwEf6HKuUghW4XyD7WJHRXTIFCw37l
 2GymE4vvlVKZtZpUqINZ1k6+zbRlpKiDop+V/ji55UhRfGWhvTX/UBikffi/qQ/3MAWmim4kMSppm2ZXVvcvgngxR9sn2k4AejA6RdaruuMEmgx+VdqrkqoA
 oIYsy6cTJVKfpmJHoS8EnVCZwPXTUyBFGFg/4eT86rBoP5RT7THBN9+7c4xx+AFNCmC2K29szfogKY+05LQzww==
Subject: Re: [Buildroot] [PATCH] package/kernel-hardening-checker: new
 package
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

Hi Bram, Thomas,

> We use GPL-3.0 to indicate GPL-3.0 only and GPL-3.0+ to
> indicate GPL-3.0 or later.

Thanks Thomas, I got that wrong. Bram, please keep GPL-3.0 as you had it.
Only the missing hash file is left from my comments.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
