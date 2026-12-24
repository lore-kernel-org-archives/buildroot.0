Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C30606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MsQH1gFp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eQVKPyEr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A698660B8D;
	Thu, 24 Dec 2026 07:42:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2n2sBViuCrYJ; Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF987606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098168;
	b=psZYDUsy5fcKSa5nFuXKVZ/LJ2BGTIStC7X9iyPnL4PwHJgjJFLEJRmJy3mkeZ7O0PsE
	 pXwZVZQaJEGcxmvkUyBg5qB6LxB+izavn7vqGpSBd1rixFZocaGyXPKRwMhpqAi85bioo
	 9MdvOGNlhhgFXRpTMP2HL/5diauWqDrpu0UylJZMfRB74BjHV6zf8JqTiIKjynkjsfVy6
	 g9yuyVIxGgmmopPV73n75495Vvi7Zt4nptauBiB4jShjb3pj4NXZz9gvrAJjEIT/EXpXz
	 EXzxGvpUd13MPiQe1e1VQztWcHZpqx0BIbt3CawJcjToutaQiHe6pzWTrIA+RfFoBgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VSdD+j0x70HXYVRCzL+N1FudScmb/+AZJUOdzNkVGjk=;
	b=G3i9idgWUFegyslP0wU+dGIdft0tLIeCxh2tuDubLhX1Q5vIzU1E99FvcuCnR6Mpubc0
	 s8eOpImrB9HzngBtzWdbzFYX/4YS0SiheYrLpalyGkgEu5PdXrN5Xf2e0o4t6NHoeAtTy
	 M2fWJZeZljZBCyrSKQhjGRCi9cT9vCvKhof2/F18LixizHmodrJUCxtKgMeJiV62ilZno
	 yqC3Bxy9Im9DoxlNAIMi39WjWX7tf5c6Nxj9nzXJaQ6HF61gDv+kSkAnYEUqzvBCSCBqk
	 826P2iYyIBnKz2XJxSIBDxMoCR7kovbUPFs0pbSMhOZVhPLjR8jO0BU5WYU1sr2WXZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eQVKPyEr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098168;
	bh=VSdD+j0x70HXYVRCzL+N1FudScmb/+AZJUOdzNkVGjk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MsQH1gFpW1MUJDGCCpoCBJ8fPkBAxN17ZQG6NyV6HpDmDWGozThbVowNYkEgRItJd
	 TJWTqGjcYIyCBKCY0HABaaYAR+5KaYUiJ7/xePYNBmOFbG46Fq4ZS11Jeik3+paZhr
	 XLGqwKSd6bXT3eTUjTdt0aeo62J8i0fab41x7/GJFHdwChpkvsAM7ZxkOYqgwcOXQN
	 N6GifM9Q7gZP3YN3YsY4jkfs0JiCo2VDiG/O1W2hqaYxxc7rv3htvMHZpzpT/iig8g
	 jiD7SYVNw5ERwF+qwz/aZysuc+k3AfE/SJ6z9NQ41aigue0j3GFytGgAhvWb2cioZU
	 cNldR73agb11g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF987606EB;
	Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4627B6C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C7E760B0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SwqMoXcDnbcv for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 42DF1606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eQVKPyEr
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42DF1606EB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:46 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdTJxJ2R3iOfWgdTJx6jik; Thu, 24 Dec 2026 08:42:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098165; bh=ZUgee1mSFUKLyvABLIxzC2SMF+COmEw236KiCcYQN1I=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eQVKPyErCd9b3YV7ZPmpLKzKHm2xnWW5FXJc5gc3++wxmsea2NEJ8MgXeqfZvBNOg
 G6j4MvBDDBBhdIqF3jTiLShVdroZyVnxE579XaKespOwR1BY3XPkSR4qvyxeipRd9T
 pnjXh4knnauZ3+rekKiikosBbekIdTASeamsbcIrjVdI3Uzl8qEZUiZZjVt6JJEvHU
 rI2fTY7mjvyRUMjt7dvbHNe8rhbwFkACbxk4do/rlSJFHroztY/YRlPDNZeVd98Q9G
 tQJqUoHYA4656//QomzjnmmnHB+kMDRSQlOvfZdREFNfUv1qls+/a7JWdMJWXgVrIB
 LA2SVd6RVhgkQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Abilio Marques <abiliojr@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240212021255.246556-1-abiliojr@gmail.com>
References: <20240212021255.246556-1-abiliojr@gmail.com>
Message-ID: <179809816592.598798.17887134888253102779@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAF4/k8cUUCjKhVZlzJhx3odnpABPbiiWSIuXo5BjSpUnOPPPHuIjpXk8b/oYzcFtAdd8eI+BFMiMDCVzFQZXT6O9P+dENH0jfMJxGrnQ444K7jSbj47
 8wo+JnvkRYjKfekyDQrwPLoF1UrUWJhxVPrjSJ1jjs7cRxXI2xUJ8GFTxc/nW4bkAUQJzCXzSXkhiY/oJDhoNwNZn8q9HthcJ94Oh1IiksfYxPOUExP7WhVC
 8bN1Rt/Tu4I69/GGqaYQKrwK7OPcFQnv/Rtgpsi30VQ=
Subject: Re: [Buildroot] [PATCH v2 1/1] package/micropython: add support for
 manifest.py in the configuration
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

Hi Abilio,

> +      can be frozen with a manifest; freezing arbitrary files is
> +	  currently not supported.

This line caused olddefconfig to stop with unknown option "can". Please
indent it like the surrounding help text and rebase around the current
micropython-lib options.

> +	FROZEN_MANIFEST=$(BR2_PACKAGE_MICROPYTHON_MANIFEST)

After correcting the indentation, I built MicroPython 1.28.0 with an
absolute manifest path containing require("requests"). The build froze
requests/__init__.py and I imported requests using the x86-64 target
interpreter and its target libraries. Could you document how a relative
manifest path is resolved?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
