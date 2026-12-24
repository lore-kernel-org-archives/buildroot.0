Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F701606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NNcICPZo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fpKfR9T3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D11E40C65;
	Thu, 24 Dec 2026 00:04:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IKhs-y6kSESq; Thu, 24 Dec 2026 00:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4952B40BC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070662;
	b=QcUtROVVijC364BOiv92fbyPt4eNh/Y7CKB0hLUbX8LciHGJS8iv+Gk8OIZmAiFrrBGQ
	 7Bd6Hh+ylOMnO4rXLXdvjIe7j6cEhlgRmYM1xEwkPZfJiM1/YWpjltr7DVxN/F3ROtrHj
	 GRYyJFAYvtlsmlY1He1rnJ2i6c29O9n8TnolpcW+3JtuPDZe07/iXbgy8arNYRf4FYkeY
	 2s79xXo1WkG/E76NxDQSAf0GClMtImsZT7kuVy5EKBwLIIL5b5qZ07SmDLIF3VEQ4x1u6
	 Lf7FiQRznuILwhfOKJsmljqAaTJzxq5w5U8Jz55gH/4drU/xf/PbaERsyFDt4eHAgyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uCWLHbap+X1shDyDTV7NrwsU28O05ing56kSeR624sY=;
	b=eL44S6SAEePrQs9Ui+dUp3gR/r3j0CrUcgesA+qYNJDw6Y18HiQnt5em5YzbnRqREoz6
	 sZfPVnoH/62IoXWkJ2owROR8s2PpLWgLxwWJHMTebT8+k0DgX5m3EJ5/L/UUKPkrPe+W9
	 mOWJV7nSCghg+snUEW6tBoC4IYOFMb5DSNQ/qfKynW7P77URAkCItP3+GRlf9nQUbdWTD
	 BgjIPtTy+WHvcmKJokmq7W6QPzFW9BehFL4aMXjTuvtDeXJJngzv5fm9rUClb+1mzq5cV
	 yEeyPeND2XEL0wgykGUrTUAwihVwvDQpoeYYcJko29OslFocX5sw86pJatsuaY97EqQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070662;
	bh=uCWLHbap+X1shDyDTV7NrwsU28O05ing56kSeR624sY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NNcICPZolR+mtQvJCjMHrZOqD1hM4Cc2A4sdHB1s5pMX96WbivA6IEnNqy5pks/DA
	 bbbYH9vr+CxCDmzAlSvKtDzItfqipJYymWeqLfsn/6UZpDrqkYC6VElAG1U7XH+obS
	 +U6FZ6GPeX8fxKX9tKtSRYoXb9z0KkUVWQJaYBVPfQNa1IypoLbuRJb2UhUehM0DG+
	 Px40vMJqzSDfEjbuN56jEo8Dh7cYC7PDdl1UD8pMsr2mAVz9tqecyjDbQKHfbJwRK4
	 ZDCjzOYS5DYPwdBbmqO0VDrXN3YOQalEI3XNn7Z6nCwkMe2ssP25nvcawKNHh4Q1kP
	 Z6HT+nkRp2ZHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4952B40BC2;
	Thu, 24 Dec 2026 00:04:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 91BF72A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 77EC980FF7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 06tACKWJUMXp for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6692480FB3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fpKfR9T3
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6692480FB3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJXxqAvNkTaPgWJYxQv2Y; Thu, 24 Dec 2026 01:04:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070652; bh=COXC3BBeHDjZLQjVNnlyY3tBHOb7uT1H2fiR7Z+Sxiw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fpKfR9T3kVAhJl3nVzVOzQnJLaAFWT4uSrejwNq/Bu3Kycscjk0Ter6ODDrPLdlSt
 Gxli/4zj53/ogdI3xYGdJ+PmM/4IfoxZQYoqJD+nzeWQJkmN+wjnz4p1DSGpnQEld9
 DKxX79z+1+2x8QSWjNQHCWDVhD6tvyuKEtUu+IGxyGrLceAwEbEOsH4ZDWsTPmd7mc
 hUPduaJ2Wtc6rNGgG5vZhucNRrPIZ1e3NujxEAkLrXx2jAJUL/l+FPgMo3N9FlHZUx
 gU1iaeVFXIN05w5zyRGM9ueQ/kNOEaY7pFG3To4pILWJ6IemNir8t+H7g5WXcdClH5
 WpeY/kXlZ6biQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?J=2E_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20251229-rgbmatrix-bump-v2-1-e89d8f364991@gmx.net>
References: <20251229-rgbmatrix-bump-v2-0-e89d8f364991@gmx.net>
 <20251229-rgbmatrix-bump-v2-1-e89d8f364991@gmx.net>
Message-ID: <179807065275.901642.6149946386436759635@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:04:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMY7xMD3dkxIliZJ9pNFlVVetcxkqbpEPTHKFLErNXxcljENtN3JkNSZHBKayUvBD5cftkSNUAfuekMt4mxyfL2e1FJ/CbundYKDf9O6zHMhrvXFhrs0
 /usbPbmbFqNhwVThCIHOiKN6GA6MH10JrcG1IRNHub4gYdjykVIFPQhMRJ9uIxT3OCYBLqIJu8tlKrDIn4mm4lnagjdxgrg2tYo5EUCG8rpyWrVAZE8fiWfY
 CzQLgBq131jL9rw46X6hqvF7+npo0pm3TfILqEgSWMU=
Subject: Re: [Buildroot] [PATCH v2 1/2] package/python-pillow: install
 libImaging headers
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

Hi J.,

> +	$(INSTALL) -D -m 0644 -t $(STAGING_DIR)/usr/include $(@D)/src/libImaging/*.h

I rebased this onto Pillow 13.0.0, keeping python-pybind in the
dependencies. The ARMv7 glibc build passed. The wildcard installs
generic names like Mode.h and Bit.h directly in usr/include. Could we
put these headers in usr/include/libImaging and add that include path in
2/2?

I cross-compiled the rgbmatrix shims/pillow.c with a dedicated
libImaging include path and Python 3.15 headers in the CI container.
That produced an ARM EABI5 object, including the image32 access. Keeping
the headers together also resolves the quoted Arrow.h include.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
