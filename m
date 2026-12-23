Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0106D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n1Z/OT5C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fHzuMekb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D331740CB9;
	Wed, 23 Dec 2026 23:00:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OlYdHtuB_n30; Wed, 23 Dec 2026 23:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3283440CD1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066846;
	b=kpy6iqjnmDbp2x9LSA7h2D06RPrfLMcEbQP46kcCMDa4xNjePFn5kXRxwJTJfA1bZ1zy
	 mPeZi1zsnkNcX49ODJkiDctHK+tHkAet/1UyaBlptjFZsabc2fDIJW0rRtwy4qdHRVVl0
	 TExfrl3+CpiYgeSm3isHD3Vpan4s8ez8Q+vXSJPlj2niFzqwE2AoQsoQFkvx9ClyC8CcP
	 hm8F85A3+C77MnqqtgxRFO37PtOczX7zvvim4ThpTFQdsISJ9P0fXUlF5Se5dLM8cTUyt
	 Q5UZu+2ppr5AKI1VtI2vyEfWwQngAzzFpGYPbe1annFDzv+5Sy594WkAj5AeDCVjGeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cVdm4FDz9yfA6A4o6aD+k8f0KmycaN6kmAQc7tXFQ+Y=;
	b=mKDsaaAMAyq/FQYP67HZdWIPZZnI7S+o3xYMaZ240Hjp8lpLF9ZRoQBRmYW0OR03vC+3
	 Y9haBgXEfuy8KiDUmV2etvAxs1ePokJl5HPtkCfqzDfHKXYnHO8Zd1tVSZXtt+vIf+9za
	 +Tu+Bxuw+RUbFjAqTuKwzjWeEOwon9vQ/MpSK67WgCMpzDofLGsrFffkDfAuo98eFJieh
	 jwgQgyaH1qQbkT6X5aodFdMEqGupdfuWQw9lJroLIu5FoZOUZRYrxEh3020qNk7qNKDTR
	 6KJwq5LMicGRbMPP/usrb50H7Ui3PXbknQXyrYERxZU7GAKi9zmyUBD9aKFviJCDHUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066846;
	bh=cVdm4FDz9yfA6A4o6aD+k8f0KmycaN6kmAQc7tXFQ+Y=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n1Z/OT5C8awvwEuz/B0P2zszITYgGopFntKG5sM+Je0PlbgvNpF27kWJJMYfOCPU9
	 ZfTGa3hmLnRjkK5EBVleP6ZCGSUT3bHNzPMRsH8bhj7gXAxuLqiQPJE10EQUb2RgdP
	 yWG2qZBeQBRzVEzHn4JRLgIXzp8UfqN2pwIGGRUyjY9XzWK26y3zUpz/5yVUQEs+Dd
	 6S09/H5RkSI3ESeQ2N/ZsOP1sUxo1tAXABh+x3fCIqoSaYBffwRhCRPFo2OsjwAoYP
	 LPkTqJWhe42GnMNp2N6dgx+75meY01QSHZw2NT6k3gbK7Hw88rmtybX5aX5A309lN3
	 s4giXf98D+LFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3283440CD1;
	Wed, 23 Dec 2026 23:00:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BF9F2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2D239810E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x1xaa3GoCVoS for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 509B381097
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fHzuMekb
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 509B381097
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVK3xSigJFSE1gVK4xPxBs; Thu, 24 Dec 2026 00:00:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066841; bh=xUJOTpr0Hx0Gl4aA90P5O6VXDECMCKvBLCW54qCeGV0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fHzuMekbZQ29pYAjIP5/aOiu3qDXbbS+wb1EbRteF55g8mZxds7wFltLoeXVOpcR7
 EOGO0b5NkVNl/zIuIVtiljMKTU1lKIRGuE6TAZaCDtzHQvrOIim7PnMZqPm/1M0lYb
 FCp9jEAxGcenIu9NIQ20yP15QX7HuH4G+1pTC1egz/uLjm38fY/VACzF8vWqCbQq9q
 DVze5bbmQoO5GksSvn18xfV3PURoDeZ/VUUgl1ZPfxj1X9ruXHebRZDtnh/PW6gff5
 Ez3VmEDuBmk/2FxJX4k6Z8YPOBmg5M2s0Sb9IqoKVftU4Kvi99Hbg99aJcPU+HLnD1
 9Pmgyg8gM9Pnw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Knight <git@jdknight.me>
Cc: buildroot@buildroot.org
In-Reply-To: <20250925045115.1655-1-git@jdknight.me>
References: <20250925045115.1655-1-git@jdknight.me>
Message-ID: <179806684072.1224430.1231973675780214326@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCuDUwvdU9ddILyZtF+15q/eqnZwgqrFgb/8O5rBHGZMOhadCzouYldR61CBRF+hNa6lwE8xRczNE4lV9RDcz4+l+jGLwD+QGsZPKBEYWSe0Te0bj5HC
 ZZwMzcliiwQ1LiR1//B8Pb/zK0piNy4D5Bsnhk2nJlYTzl0X0byxfTW3L3nN1Rm4j7ZLicZhnp5/06l+//2kW2vwXNV7JIeivpHXs3UI0WxQcAIEnmOVKXUx
 QtXREJtH3FzUl82ZQ26g2TRMwQU2TVhsJabaMkKBKuA=
Subject: Re: [Buildroot] [PATCH 1/1] support/scripts/pkg-stats: configurable
 upstream-check api endpoint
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +        loop.run_until_complete(check_package_latest_version(args.upstream_url, packages, verbose=args.verbose))
>      if "cve" not in args.disable and args.nvd_path:

Please drop the extra event loop at the start of __main__ when rebasing.
Master already creates and registers one at the lookup site. I kept the
latter setup and passed args.upstream_url to the coroutine. With a mock
session I checked that both the Buildroot project lookup and the name
search kept the configured base URL, including after a retry. Please
rebase around the current loop setup.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
