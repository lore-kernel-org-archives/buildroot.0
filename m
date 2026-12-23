Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r/kdhS+1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jSi7UraP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25367608D2;
	Wed, 23 Dec 2026 08:56:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id knox19OS1hBF; Wed, 23 Dec 2026 08:56:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4585360AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016210;
	b=pUOpDpNQaKns9mhLsuOXTDep52GO8z2sSSBn21S4QlVgoTFIu/+stLM5pB3qhs4of7Dt
	 ARuH5D1JmKt8bxgaCCLI8bJMBvjw8oUZ6nal04UXGWzOpHydEbkMec1CIAmFRZUjV4CT+
	 ZnHciop3gbxAhcW+pDKh80joamS+3S0lPVsgy3ZNpxEwiRqg+LkBTspo3+4wdb0UnxIjM
	 PfDki+mRxOISNJOy81jSPdNAq3MTgBobxSZKj+lMnZ+KRguH4WaEEih6RfJdTqjaFBcvW
	 mtvXFakDrHuI5d6/eV0KPx0AylbZ0GTm4ukL6lKQeCL2Y5A9JZSetAtyYm4sN2vtXCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9tjfWM9gRn0+Z4eNFbc7jSHe8oMHKfdYGO+Tm9IXiro=;
	b=b8gw38ragxLm/3UvTguhLci4Sl2QzVwLwpyGHmDnnOIflTjpnZssvIzfp7NfAgWDciIY
	 2rJNrbKY4KAgzWOZXEfJck6fv71X4DA8BHNRsgBU8W1/F3VojnO+zG866aamzJp5Lc8j0
	 RuXB5JZULcIZfhPr2OV+0FDZh3CMHGCojiuMjCtZ0Hfsl6suhiTt3m6Av3rPFmYsAqPLD
	 253kqyWl1x+jWhb7AQReBy9lJykW57zv5iVI3JOKHnajAXrmQag7RinabrC8zLG1SudIp
	 B0P4W8lwCSfr0oU49ZbiPYf8USd1L+QT7xrB08HOxa/fDm/8CyINx8j7q28VXxHRrzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jSi7UraP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016210;
	bh=9tjfWM9gRn0+Z4eNFbc7jSHe8oMHKfdYGO+Tm9IXiro=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r/kdhS+1JuCcP6HwfRc4OJzm7mDRwICAt7cSaJ243sKUiAPjnzGLyKlG79lp+hTYd
	 XDc1zEzSdaUf7qdvEwpHx3rsuPTA5Q2yf/q0a+Y2S11rzqy13dWFhQaV8Snpb7axFO
	 DMpEtHxrJmFUnI1nal6l3J5jTh2bRhjL9QWYu/w+UCU7qnWAv1qeNOsb85C6wPm2vB
	 uK70t9VoQojUCK/dU7O1fSbDktIrsg0AM8BUHPizPloko+Jmnd4pLqywp3r3zxjp/F
	 TJg0JI/GsOOzQMQkzcBdzrBPejC0ndk9V1kqbiLUMuMU8tv3VwlhOCp9xgarCedOfY
	 vznKJyYT2PITA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4585360AB0;
	Wed, 23 Dec 2026 08:56:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 52A7022B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 38E9660AB0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ltCdE8JKyeC for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1058F608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jSi7UraP
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1058F608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI9Kx4XdS6VShgI9Lxh8uR; Wed, 23 Dec 2026 09:56:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016203; bh=tZq8L6lxS7s+oUJHDdaKwNF5R+B7mY5kOHaKi9effRw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jSi7UraPdTPFkknOYOX0incjxiXapRrqbNb64GOiR7heRlLiNME5jXa4Mv1ky9Yes
 U7Y4hEaYANrHBAhohgzxKXRvS79NsvDjGbnLEYIMZRreUnegX2/moBE35YL6kFKRQq
 f7aFO1HuAm7j13CaGhW+FlSalOM03VwSseUBB3rBtabi7Kt4bs33PX1ihaou0xaEyT
 1af4N2zUguDatzY/518mVydKwCJPWyC7V9JAZr6+Vkw0/bQoO/7YME7rYuvNaFTV2M
 1q5/y2WwxgWSTKi5LHkSL+MlpKGfpOj5chFF3tNPg3MqsijazQWyFluP9sX49qylZ6
 ceQQEPNfC8U9g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: bernd@kuhls.net
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:42 +0100
Message-ID: <179801602340.3730859.337156435694405975@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260616062759.1188404-1-bernd@kuhls.net>
References: <20260616062759.1188404-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ69joL4Zq+8WWj/jlBM8zY/HrXTwjnajNRdmSbhiWmiaRVzrYz/WoNnGeWf3VI8OAtpdVVKUuUV+wln8l1rvUeggVv7CenVxXni6vJaX6tr37dWOOv3
 l67pAwj01/gY6c8oqYqOJwUkdpMFI28mY8gTnpwJJlEv53UfOtSAV33xFG2K12XFH7Den7j7frF9qt8AEjm+5WQalBPCHEMAjc6YpGGMMXvZQymryjo5DtXM
 6SZuUjo6on2Kn1BT8UzuaQ==
Subject: Re: [Buildroot] [PATCH 1/1] package/zeromq: needs host-pkgconf for
 libunwind support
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

Hi Bernd,

> +ZEROMQ_DEPENDENCIES += host-pkgconf libunwind

With libunwind enabled on x86-64 musl I compared
ZEROMQ_FINAL_DEPENDENCIES before and after the patch. The original list
had libunwind and no host-pkgconf. The patched list includes both. I
checked the dependency graph only.

> Fixes:
> glibc: https://autobuild.buildroot.net/results/60b/60bc013765ccda60e855026844adcc60192b04f4/

Please keep the autobuilder references and add the commit that
introduced the optional libunwind dependency. I checked the original
diff.

Fixes: 0d0ef33bb74a ("zeromq: add libunwind as an optional dependency")

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
