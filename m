Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6DF606A338
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qWWmokGq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bfx/m/io
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BBA360B08;
	Tue, 22 Dec 2026 18:55:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id itwPLG91NYSP; Tue, 22 Dec 2026 18:55:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 745AA60ADB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965723;
	b=Whx6rYoGvMWRxqEuuJI0pUp/Kl/Q4eUGupAuzSTKslkwS/hemnLyyKvKCrZwgaGhNnEN
	 p+Ept7JkykZKZ1B6UMNzUviv2i2OVlmfav3clOrsiZimfMFXE1znpEcSJKwosMgHXvaR3
	 PZRvqM+nJnEzzBxvb22fLbOeQNBtc54rfxJHsXJThSY/OqS25EEKiS5et/VC1BsPWToa8
	 mbxgjjqlplPcVcyHFyHForrI4IBR+eplTlV/uqYPousGErNSj9kqaHvWPYYc+lKSB3EPx
	 b4lCWgL62k4NOp05QDWzkIiYptILLqwQ8urbcVsn9QUk++Bm7LEb1dU4IwvKcn7bl3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bvurE2QFAOYr5hpQ01+C7Ir4qHVDkzMkZmnQVcGLDB4=;
	b=co/mtQ136qL2ndXwgtDwGzTEwpFPtc3lX3B/hm+M5vuIH24yjxKCP/eg4oGp0xI0XqlK
	 Hs0SsOAzOQoWvPkVNVTVY9nqfIMVMtRm4WAXy76SApufsCcGwCvg9TriOcab4hCS7boHy
	 8vRI+seERwpUItSflnPJX7F5G0SUKTEwonGsNUcwRBJuh0xNBoMWkTnMRdy1SwhvK13pE
	 JrSzpRL2uX+Wt3Kg/FsRF/9PB8Nu+NgMJHjToGBItLJkJpdmqdBSVsEr0zWNWXNsD7rKy
	 6maq1/k01b/DJEZG2jtHcJawYKBxYoRbXpPHes8o+CeEo6J8ZxpLQ5hMeS8GRHA8DSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="bfx/m/io";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965723;
	bh=bvurE2QFAOYr5hpQ01+C7Ir4qHVDkzMkZmnQVcGLDB4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qWWmokGqgSkw1NjSmJPmzA2bzzDtEo8qD7ajL1+pwNyXvanzdHM8TaTspZMOdR/QW
	 y3XQq6z70xVVSVZ3pwNKnq0TVYcYlcr4t2tdzC4OIgUbA05aNN7V66U/JCLYbg2qr8
	 65wJjqJPbN7NrAFdZ2oZ7GhWeX7YSdWmwAa+BIhKa/DLHdiC+1mmJl78qpAdVb3D5F
	 6nvjiZRPkdYLW97buhbTkXjJu2p1LjjAbENJLIHGu8ZfmyMRzc0eC9qb4OY6klix91
	 ivFwjLkbGSVoa5b+S4s2Z/UwZhwD6iGd+UXKiiuOpL1MouJXh7aO0mSiRUzySlLLsE
	 2XVH+mhxWlS4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 745AA60ADB;
	Tue, 22 Dec 2026 18:55:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96E623B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7B5CC60B0E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KLi6HjjXZmrP for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:55:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40AF660AD2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bfx/m/io
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 40AF660AD2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g512xQnnTW4Wdg512xeW1s; Tue, 22 Dec 2026 19:55:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965716; bh=WWZhbWbPo2bR9ARc8QJ45zfURJWAga4YQKXgwRk8TCo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bfx/m/ioTvOIOU0P8TgyEHUA9JTEMxBAsq/bJBgVdrEvGGbuSoUCQmO3Ppa5Yq4rz
 Tnm2IWK1BzMWmiebDt3OmfN9Bd4N/XIqbwX43/Aa3vvSWi0jTn/E29qEP775w6hDvo
 AaqzZ5USV+Gko3lqfJSldM1VC+didkKBMPlTuK8vL2XH2anJ1GJkqBFC117tFs2Unf
 piQ+0NpqFQ71Pn5d85dkgAh3HeUdsZDElk/6+x7AfJAmkkhrDIMQvlsWp00m+pmzEe
 NRrgQXebd9Vl2o1L6kHMluqQvsqIIGtUBYDxqQHtxdi3nyAzlNmfaGgxCuaKyqlT3Q
 vZSj7CP6Qtxmg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: elmehdi.younes@smile.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:55:16 +0100
Message-ID: <179796563186.3605261.1849761484723266202@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260316082455.1392636-6-elmehdi.younes@smile.fr>
References: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
 <20260316082455.1392636-6-elmehdi.younes@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHgpDA8Qvheiw2NcKu0esZUvAf2FDfqdOdCEhE3VSF9plXZxRaLg33nS9aF1enfvhXa9yJBj3QUZUOxBgSapQzCTth21C9cS3jPPpxQlCqdYB0pEmv4E
 wmLT3FGip73xMo1v3Sv26Yy5xoHq2H7AyxO2s4F6nfHadPXxWhY/R+uZmz7kdYCS+eI2XLvZXlRaMZCfkYs/x5wOf/rqJ4qpIJfHtW7pN7kpMkeJevcqkjfQ
 ssx/Q0AsQa61tVN80UteHSfVvsx6qhXtJRuKbiN373M=
Subject: Re: [Buildroot] [PATCH v3 6/6] support/testing: add rust-kernel test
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi El Mehdi,

> defined in linux.mk (introduced in commit e8a9b81d4c). However,
> Buildroot's kernel build process merges configuration fragments

Please refer to the previous patch by subject. The local commit ID will
change when the series is applied. I also see a second Signed-off-by and
separator below the notes.

> +        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y

My test configuration resolved to
BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_BLEEDING_EDGE=y. Could you
select the intended toolchain explicitly so a change in the default does
not silently change the test?

> +CONFIG_RUST=y
> +CONFIG_SAMPLES=y
> +CONFIG_SAMPLES_RUST=y

Keeping this here makes sense given the fragment merge order. The dmesg
check covers the sample driver, but the test would still enable Rust if
the fixup in linux.mk disappeared. Could you clarify that distinction in
the commit log?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
