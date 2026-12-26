Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0472A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=puujsnAU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=F5isNOn/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2AF1405BA;
	Sat, 26 Dec 2026 15:44:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ccsHsNv69jFx; Sat, 26 Dec 2026 15:44:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F08C440585
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299890;
	b=BSHKReLtanUmQsWLdPskSBy3AJfZJxRhAowoyJCbJXXphhhHdkgHTi+2q9KBvWZaUAVW
	 /RFBcRZOuLBfFlD5V+fR8ERdDRxAiXgswz2BXGelMWfPuNwDEfiJYDLs9pJoDpoGSUy/2
	 OpmcYN3VB1+XjlLXhY2jSdW9OmrjcF1eI65ubfIATy14iTPYdJEoUKv/6bKsskQjEEHS0
	 uYJ8lo0kE9ClwfPoCVHuSuKiNeDbaGggR/Qkg1TElkXAzNCk6x1hZFrS3iAPr1bMRT7dn
	 k2cLNfF4zWBOhin/E1p4WTz8vFW3nhjFntyMsn+sSbUg6aIN+a2F1CFz7FYIBk1Gi6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299890;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Sx0JYOAShTXHBxd0rrg0roLspfETTL+dB5JzCQyw5xo=;
	b=Js0wWL0lD11E8D+8XXxMZzH9Nhy6qAsSQ0ATcvOxgJM4wW1tyG3MNzw2hlrly+JN0QyZ
	 Arp8FTm5JlMMa3qKKlh/dFuzmnRXjnm8aRaxs7rQ6TPzTrGOJJlHBWdPBRNb4Cy4TIn88
	 BtUKSMzwivVTzfYMGj8Rn1NvtrSp/ZQb5ZR7aL9G3Lprg9ttL9JaXwdW6nN9WBv9NSECy
	 NaVUabT+fg+KUcXRSLMCP5X0Gz1zhBToyPyA5e5x+C7W8Y9slt7YxhvxUj2SzCn6SLNff
	 WWhSSajM1Psgih6TDMyxIIUUHioyjdSssqnD5uV6/ExUKPSkrrHlbcGzeknFrcWDFeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299890;
	bh=Sx0JYOAShTXHBxd0rrg0roLspfETTL+dB5JzCQyw5xo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=puujsnAUDoAS8HUk9Nli2op5F9lSCzKE7fEkIiFsREtKSzwPfhN2kS9f9Ia/wf5Zc
	 nvXe9CS7KQUla/l6N/Z62nRiBnlPsNBd8B+Z2T+nejlZFKrxx3M5SRYHMbPUzbUyVd
	 L4yH4DPBqHB9PWUYIdRT82COxwdp2obVZTEwmzv27f/E3yLmeeeoaaHx/jejm9llMM
	 4c7oe5gTs6CzM83RL9VZijWSSzrBqYc3SbRmDGa4yA7q3+7XMVYrJ3j5OFYuIePxmJ
	 X9AGRhXw+VPeuCeOzp+e5K5SdSUwc8UNtUsw2J9ssg7xTj7qbV7UMVGXjnevGnG+Oz
	 OkhkWiSDtPCaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F08C440585;
	Sat, 26 Dec 2026 15:44:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 02A4F22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 001AA400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Y7ipMM5q4ix for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 244ED40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=F5isNOn/
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 244ED40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwox8Cb7ct6mhTwqxIZlR; Sat, 26 Dec 2026 16:44:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299884; bh=7RcRtx80DW2AqN6nKnrSARJNgLGaWtFvrwIVBeZ+uSg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=F5isNOn/7vn4PpoI8Xh2fKLwCgpIwvsoPKiekNdP6ydYUCupWNHPbzPriiZLrDk13
 j2g/WlBwAzBfyQcrYMcE9kYqd6I036BKUW/qtJQot5nJnBoBDYgn7PzDpaCpCoQEan
 tUy8XvX5/TaNJu1GUf3ynXPRbaSBoMk9x24puqsWD6DuBU222zg6KISQMd8loEqjSH
 75cyVPfZLpVrPbB41LYoFETeTJ4F8rvnL4QT/pyX0I1X+szfgN3uBl9tG70HcIUnKS
 u/jcAx2Z3G3EElyGgZTc0rN0KZwxK3QJY1LvpwR42m0Zih2lmko2JP0DTjGFBJ7zvd
 xa7VhPaR/ZB8Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: alexis.lothore@bootlin.com
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113-libxmlsec_libressl-v1-1-8cac6c226064@bootlin.com>
References: <20261113-libxmlsec_libressl-v1-0-8cac6c226064@bootlin.com>
 <20261113-libxmlsec_libressl-v1-1-8cac6c226064@bootlin.com>
Date: Sat, 26 Dec 2026 16:44:44 +0100
Message-ID: <179829988473.3125045.15667224169499403519@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCVF9SONQcXPW8VIkjIhJOct5gZyBXkAYaF+Vo0w/izNfkWicZObrzBxd5+hpbpX3HpWqRNb3x2VL8r2HRN/pGRYU6qU5AtJ8N4EjPY5lULgl/mDWzvE
 yOje1T7eaOg2LsO/4Iaii1FDGkjxD9ACFAa8dkPHJjzEH7pHSnDCaTCYI0I2quyLW1z1bM9FAR/MZ4uRCKaQ6zvoDSRHF9V1Ktx6yg1LzkVsnPwceAO1Qk/A
 jSOWuW2e5HUsi/5f6hqsbKTbhcpcBioxwjRbe5JEGle6oWMlcl6dV8hVTP/0Y1sRv4TgW1CsaQjuZwupu+Tj8Q==
Subject: Re: [Buildroot] [PATCH 1/2] package/libxmlsec1: fix build with
 libressl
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

Hi Alexis,

> ++            #if defined(LIBRESSL_VERSION_NUMBER) && LIBRESSL_VERSION_NUMBER >= 0x40000000L

I ran both tests from the next patch on ARM under QEMU. The build logs
confirm LibreSSL 4.3.4 in one image and OpenSSL 3.5.10 in the other.
Both booted and ran xmlsec1 --version successfully.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
