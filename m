Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D693606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tkh157d+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IKvobI0L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7584560B38;
	Wed, 23 Dec 2026 21:26:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sjdKt0erImma; Wed, 23 Dec 2026 21:26:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8A23560AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061169;
	b=ZrjSXFwHczp1PzLAEhajzlYoOy9TZQz2NbjC9bJojF55w04Y/LJQICXO6i/FQw81N5kc
	 0V4Ebj6lqgsvtGaZouUw7O8lEOx51inRzZTKXRgumcLz19t6gspGM7PEEEhk1fNXETnxP
	 kF4QZeaCy/STfgTr0lVCdkhiq3wUmXKYaUAsdOTpm/vWczs0uNH8rcqMiB4OvIOk9Xw+4
	 b4k2qvOBKV7l4zpdjfIvJJloPK04SpO7KZ+Ux8wvYYVzez8Ex2tPrA3yw28qcvH6usQKx
	 LeT7WYfJCHYUv9oURiYwebYiTa1T5/5jV+uUjhByP0/RDmKpAg72jv3a6Srr/WDhFDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Le7ejhq3A+F37u8cGcG8UbetzaB4keDMDBbyQDUtnpc=;
	b=jvrpalYDf7p3mVRghjeVbfBMI5OdquIxdtOfC8PRNBu8VzSdOIF3IuBDC8bkMmzzega6
	 2KYY9iyLaaX4VsQm93AvlWq7k+ZBLiY6njCD6+R/2qyZI8nJ0/+ThplHQFPdTjz0ieVoJ
	 6vZRJ6eQr0+ycJGHiIv+UlMG6oADCEj5NXNRFGTAuwMjyOb40OKkrW0Jy8aHBp8CPaqd3
	 xCsm4v6ES9rKTJog4RFQryI6s44wmuyyEXaQ+7rgdUxKtlqolYC4cDCfLeuHs4+Gr3lEv
	 Tr2mynT5NA7hB28IEcC0KYCJ6F8XUNKbZn+4h4X9wNIVeN1WfGFwtgbmL5WtXBDM1sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061169;
	bh=Le7ejhq3A+F37u8cGcG8UbetzaB4keDMDBbyQDUtnpc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tkh157d+El8OUtl+n4yhxnHyhWSaCAM7jek1F4/Fq29/+NgT1vfcSv1gDV8/1zS2Q
	 azKgLMTQp/ngs1DgElxIjhjtCZmJ79zPH0FFAjVJITbZj5YgnTD5C7TqpHkWg8NWts
	 HjnssKQ1kSEdP6jRgMwD5QlcLWsmk6bsAnk1TUVySYwC9A5Y0r4rJmXbexKxuzYmug
	 SFMV2t3inBBO/BE7mVeBJr5snYZQ+6G4d4zii9aGdgm6rRM3Dgtt4a4h+LBdZ9/eyE
	 8HKCEMw3b/miKq5n1fPA7E3wh+tMm0HjCaVuyzlzQsPpQ3Amy0lZDY6+xeVmvAnp8e
	 /bzUyYOdrggfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A23560AD6;
	Wed, 23 Dec 2026 21:26:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B172C2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5CC5F80F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tDqNjvBDvUiu for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7B81080F55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IKvobI0L
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7B81080F55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:04 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqTxSAPjFSE1gTqUxPhj2; Wed, 23 Dec 2026 22:26:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061162; bh=DIOTM4mSNWI2TfeTk6ireD8esE4SptuA03wwRxF0VRw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=IKvobI0L5NFjNMfH6wPHxcadKulh4oP1gq6UXIZbK7DuL/XaIupyx3gYT9VFrF/xp
 zYZlGAhjd0946wS6Cj6Wv2wJFrnC60eI8aVlS+9YTDBKycBMcQiu3f9hngYj+/LT83
 ZyNL+dUE62V9xocDW3/r61DYcznlRTilcDEa2rRcNErLmThhf5YDodCgAiocXYGRsD
 ZgZAncymiDWo86uaU5/07ihxg3u7HXAw+nbRcd1EY9t+qEj0WzQHYGv3ARTBfyxJTs
 AJC7HUMIgPd/cZRIKy6tX8HxbbJDfhkgika/Srhziu5mmrs1Nvc4JFzF1xVgvFqgV/
 BEVQdShxf0kZQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223811.2094796-3-james.hilliard1@gmail.com>
References: <20261005223811.2094796-1-james.hilliard1@gmail.com>
 <20261005223811.2094796-3-james.hilliard1@gmail.com>
Message-ID: <179806116244.1039469.14581718538921329132@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAWrhgHelCDD9RSofjzC2GJulZBcL8xY6U0lK8bWILsSsGfMQmhOQ/wjDQMgQ087GsTsC9YRiBAPfcC4buH/uAMyhwekapcX9WcrsMUDrD8P7avYnt6V
 fyyLsmMxntqq158sGUJbKS/qugvlcoxbKgf+3Y6fBVWlDAMLf/ZEGt7OoPQyoSw8dX9gxfHYOw68bl5bVGqeN5hmaTJY5Et87Y0HZhNglYDA4LUOo8456+aQ
 uk6vSH28qipqS7BFnpsDnvCzxhnCF8tgFEBAhDkjqNQ=
Subject: Re: [Buildroot] [PATCH 3/5] package/pkg-python: add meson setup type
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

Hi James,

> +		for arg in $$(PKG_MESON_$(call UPPERCASE,$(4))_OPTS) $$($$(PKG)_CONF_OPTS); do \
> +			set -- "$$$$@" "-Csetup-args=$$$$arg"; \
> +		done; \

I exercised the package build command with an argument recorder in place
of the Python frontend. A value containing two words arrived as one
-Csetup-args argument and an empty value retained its trailing equals
sign. I also checked that host-python-meson-python is pulled in for both
host and target NumPy. Both builds completed successfully with this
backend.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
