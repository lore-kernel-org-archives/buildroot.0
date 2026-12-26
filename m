Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BB7606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BbdK+HbN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lprhG0Bt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A38F80E13;
	Sat, 26 Dec 2026 14:04:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uPERfZUUk3Lf; Sat, 26 Dec 2026 14:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5B5BC80D86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293876;
	b=tf29L0z2C/lBPnr2vomO+pgtRdhBrSKLyg2sFP7R6cFigyKtxmzGMcCDPDd33qEHXdV2
	 HF1NdzuGOVVvPQZ3599STjEkoWlk12jGps1VDvZ1CDPkT9IBhS41fTEdK9ie4B7/gjW+R
	 G4GBYuflNTTXbVEKRe55Sh/SWHYO7ZAM7EqDIVQ74QU+x12ecnYwLr7ri5LtwT7x9eKro
	 cvjNMoEWg2mZOGzhFZfcT8yBD5Vk7OUV53TsNjqU/4o7OxPKnJ/dj3dpOzzL2qEPJXTjS
	 IJtVu0cJcISKh4bkrUSn1b4WKyxkMkMUBKJ1wVGCrQh4a8XrAqnSXCpZHqFH3yQDyXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293876;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=f0DyWBhQ0oJW3U6U/+HNJDGorotpPPq7xJE6UAIXMek=;
	b=sctkX3UjVk53c9C04cLlK6M67UYzuBINUHy2qMutP1FoMyhoUdfYvXmzKa+qS1JLAFYc
	 YC6UbSRG/T2/ZIe7HbIivSQT31LEIgY2mhREzQJdj1SOKKRh9ooO8cH+WnNmXSlyaFWSE
	 AvoHt9tpr74RHl+aNYK/9MIHOBlG2CIOLBL+/xS3YN6GGBfB7/86OO2NkOqxN6nte5LxF
	 IQYSFOpkzaasYJ++Tx5/089AP4BSYvOoomV2Yd8qXRvI/r8eBzQ1bEO/p8I8BNr65uIws
	 FByUUMjicr2B/WyXDBNjIAuYlt4i6NBfdLqGzORQycC7wmaVetfkJWOcVK220faJtjA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293876;
	bh=f0DyWBhQ0oJW3U6U/+HNJDGorotpPPq7xJE6UAIXMek=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BbdK+HbNACcf2OYGdTVuz70A3ntAg0vLUj2ZE0KcMi6bU5rU/qF19lOZeZQ68eWH0
	 KNnsRX7209e1jOQLezYnpcFlDiJFuT9NOghYIG7fFVXdaH2iP34Kw+CdhAfesSJ1r+
	 Iw+IJoMZrmUj1IuOsLmN/5Ld9fJsUZUJjxDxJyghHH5iENVLzamQXb9OgRnu8qT8zr
	 R89XDtKWJct4l1fF/h/FNuoYc3GkfSrG+EGSJJBarrzusl2vOi0Dzp4oLNTU9IzeaP
	 NzdnC5hB7H9J3ZigZx4mBBmmJ3K5dogtwNHulb9aF/aqj6F96AdANY3VIzS+EidZ3s
	 INiVrMNgVrw4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B5BC80D86;
	Sat, 26 Dec 2026 14:04:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 13CFC1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0571C400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8mu28C2yP-eR for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 09B4840082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lprhG0Bt
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 09B4840082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:32 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNpx7VrWct6mhSNqxIJ8j; Sat, 26 Dec 2026 15:04:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293870; bh=DBQSL/SYTMvsEx8oX0rIOB+MhVWowSF8UZ4puoIj3aw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=lprhG0BtfWMghFMlRfCnAbC1og+AyjTChFk4y13Be5WJ88NJ2/yMhZQX5Jy/N3H4p
 8Ex6lJA4GHcTVOBOEaGpQRoJ3fngiDGJ85cRPeRxDPEt4Qw+Cx9vgEHYVBo9W2wIbs
 ai6yHwN9FXBK7T/cnSnwrDicHgtAJjTrTOvjtjTHK/TBtlilsbybXS6QIzwZru9hdd
 EQ3WdS/FMFy0WeIO23wk1059++vXa/6qfmX6Zd6AxWpD4j6oE1Op688HdKd8it1UOI
 9wId0cdr+BRYU6e9orwUp8lRViQRNKb2FpqOwr77OEL52J8sfK2jap5g/s/5sjcJHX
 gWQFBceXe/EbA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106163355.833305-1-thomas.perale@mind.be>
References: <20261106163355.833305-1-thomas.perale@mind.be>
Message-ID: <179829387070.2885404.5942158562248620784@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPmfMwbCdazj5daGtBRcZzDYmZRH4UUdfiwh8jhcGo3FCgRIdCaoEsRKaFh8iTGiwtY2ZUvGp8/S53rUeMNETztvTC9A4Qf4iZfBiwTk6XajvSOGzVuR
 eGq1dpxxNxOlKatH6ms1nGGOmB1Sx1YjtjSZ4UBgCrtI6iL4+O/SRgZCjMHuE+MXbNQjt81pnY7WDcRwF4quFt8Hc8f8IpGc4EL4NRmmWayZNt8k0J9ykxJw
 AgzkS307l1AbKdzrdCzGcU7MSoy1E9e592cPa3ZOWBo=
Subject: Re: [Buildroot] [PATCH 1/3] package/luaossl: force libopenssl usage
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

Hi Thomas,

> +	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL

I tried a defconfig selecting luaossl and LibreSSL without strongSwan.
Master keeps LibreSSL. With this change Kconfig selects libopenssl
and enables DES.

With LibreSSL 4.3.4 on master, the first failure I saw was the
one-argument CRYPTO_free call at src/openssl.c:1606.
On x86-64 glibc the resulting _openssl.so links to libssl.so.3 and
libcrypto.so.3. The ARM QEMU TestLuaLuaossl test also passed.
Both openssl and _openssl loaded successfully.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
