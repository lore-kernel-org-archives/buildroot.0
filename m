Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2CC606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BYhxTHen;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Pnr8PHYq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A414605F7;
	Wed, 23 Dec 2026 11:09:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdO8bB2f8imt; Wed, 23 Dec 2026 11:09:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A66DD60AD2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024181;
	b=sbkZZtHpX6f32Uh+WnNcq3P/5EcZGcTCuf+MFo1UMhIrmY4CykjzoW/PsYTO1ALZ+1n+
	 hytSU+ScXMM+HtCaon6Mb7ZyRmpnm7k7///S8WE7WMHeksp18DSu3gf+4iiZD/Nd7RSPm
	 ZX8ROrtgpJGVsp2Bvx0hg8PNLUosFVihTu2fGSfvntAS90w7LMovRidQFMl6jBf22LgT1
	 uV4TGFfglpFVSjUK+6ju3hBScgWmdM8b+DunxqPiJYj0dPY01tamP52lstcarsm0er/Z7
	 j4H+tYsvnGH+uxmPNcUYBgvjKU8gTqxpvP4Zc4CFfqg8oLmDRpo5KBJsMG3XlPS7z6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=N8tTQHmJ0tVth1Ry3avpzsuKFCRsO3NxMFHE8m97awU=;
	b=K6zeoPAsu5ptkdwDRqOO891pASKCb+iCibzhFxn9LklIj9wOzE3CRgfiMHWs/luoSZOs
	 A4/5kcYkhRPm//wpoUPLkm0rEGlo1Rzw3yYdIQwcGQssPRoTmdWHgCerp2rQCaSRMjCEV
	 ISqUi015KnSq4neevhNFBbLO4KGZulsxVbWhqXFcSzJOnjkF+Kb+PCPSwUG6/XxZ/hIXY
	 o2hG5AFVqTKV0yvR4IxWtX4GtE95/eaOMBkcfTEOYUCJc2Ud0rs0GKc4MoV1DEgiehlvK
	 ZGxUzOukGqwY2MmiTwxdmriNWMhvGv9niwLM4WKFwbuGQIzbooTh+5KRMV9xuOS5Xgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Pnr8PHYq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024181;
	bh=N8tTQHmJ0tVth1Ry3avpzsuKFCRsO3NxMFHE8m97awU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BYhxTHenvE3u0XesnlLzGEs4EFBTU7T7al+MaxPJDgbJMh0CMhybCOLZRkQiS5yld
	 IOhUpHT4AvqRy8hT3JgB4O7RiJXGBVuC31AC9UbgYMYRKAYy8cOh3eBzs2LFmn/Ilf
	 fMMSithH8Hx9CcX1t3/ByLS8r5Hgrb3ZzOvADWjhCZaHtXuYl+aOgGUex39J0GQp3y
	 fEtXc7zrZtS5rke3pm8VPB/tAqMgJJ5C0zCRwPpX1ZKj1qODGvUepni/BlVZzgZlvp
	 z7qnP58Tzq6fWRqHMFxYl6oKnEIWeDmsLE4gTmQ7gqbjA7iF4Q3KnpW8xHTpn1RcHD
	 cQANh9fxdwvlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A66DD60AD2;
	Wed, 23 Dec 2026 11:09:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C962075
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BB22160AD2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QsvLazeEHFkb for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:09:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B073B605F7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Pnr8PHYq
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B073B605F7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:36 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKDux6FWA6VShgKDuxiLnj; Wed, 23 Dec 2026 12:09:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024174; bh=Lkar7xZsfZIXY+m3Q+dg95tXxkDRDQLf+JhNq0ibtKk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Pnr8PHYqxWGGJxxW2NVZ03+eeDmA6EQJmEvD2qcKEPsk/40YY6v1nieITy0gRaw4s
 FhpqFCbT783SXiMjPQ1GzpDNeXrtr0KcQ+kXYI4lFNopY20P5Rtd6dcSyxQLk2pwnh
 imnzgn4Eref2vGSJnksm4MnvkZqBb9hRjDf6mWp77sYbBsyzKO8KpiTcE6BNqANzaR
 hZnv0wo4hwU/8+rz4vJRsgwt7Fva6sfliyXCc4Ec+gVl5fp8IFbM+uI8LDvzAcVKU0
 y4NzQ4WU3QdpW6IQjUHWdimxYegLOHfpnsbNEB2Ja4ULqF80DXa75QxKJOXEC7YLdz
 EL3D1nq2DliQw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bram Vlerick <bram.vlerick@openpixelsystems.org>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 12:09:34 +0100
Message-ID: <20261223110934.1742780-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260616-package-kernel-hardening-checker-v1-1-f12e90749b0f@openpixelsystems.org>
References: <20260616-package-kernel-hardening-checker-v1-1-f12e90749b0f@openpixelsystems.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfM6ys/8qF57jrPu+k+UcvdbOKfSYewDYQjleB8r8aq1jwAzj9/SSX3rbN3oabKVOicvz9r9th2t003EPMzi18MqsqJWnBd8ttwTd0eLj+1Zsr7jHLbFg
 3mG2qudzK0ogQvHAjc2Vu8JV0TB81j1PC7VdTLql3o8NvyGg8hObp+IYYWH4nI5tltXViDrliEvFuZfe411x3V8ZMDacmx6nWtzcBp+JZDaSINYVMbjywqoN
 G+z+4VTfek6zajKnE7xBxIG2F+iHQ8f6znEICF9udsbvgAbAYP/hkaCSOJEKG8Ftkl/owHCgc8dA+pukGTIsQw==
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bram,

> +KERNEL_HARDENING_CHECKER_SITE = $(call github,a13xp0p0v,kernel-hardening-checker,v$(KERNEL_HARDENING_CHECKER_VERSION))

make host-kernel-hardening-checker-source warns that the hash file is
missing. Please add kernel-hardening-checker.hash with locally computed
SHA-256 hashes for the 0.6.17.1 archive and LICENSE.txt.

> +KERNEL_HARDENING_CHECKER_LICENSE = GPL-3.0

The upstream pyproject.toml specifies GPL-3.0-only. Please use that SPDX
identifier here.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
