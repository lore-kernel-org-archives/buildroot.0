Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E49606A339
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M4chabB+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L3kFAGNr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19904608D2;
	Tue, 22 Dec 2026 17:45:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XckScHbnn4rx; Tue, 22 Dec 2026 17:45:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D18DC60A8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961552;
	b=CGOTbIkrFyKzMAOnw+R1SOQRD29UHmpdqmDaNcSfnurxlWDgX5CbuaEBwmysBRFPB5nx
	 g1++pUwThSyv5u64fHy/6EVnYhWPM/9gj5XA78gpeLCF908utbGSqkfS6oI9HZ0fKhN0N
	 mxsusaVkN3YvYxL+0ot9Eqrju4kis4EHGvBrJ2wFjDhMT7A4fSKRR1rOj5WmMgZbQmi5l
	 zYWbF9/llYjSoSoGxYmgKiD9ex9/8/3Yn+yiKThXlx37LW48+ikaSDOPJYlnZu+uHshWi
	 tGDkvJIQYT/SEXGQ7Rr53ePCgEqNIeiUioJ+wUUMkK/T+qs+filf+E4du/Drw3a/fDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9pzt/GT8K8vRRitsJD2q8qZPdCMUcqhg79QU2zzBMaI=;
	b=s9HKSgb3MVM2EZT1U6E6JlSZjMQ5s4ZWkEtTdOjmrbu5KKwlnzlTo+mSZNc/MjuxDeFz
	 i+tcZwCqUys1M4Rx21Dl0SL7FugNMn2X8AWC3zV79w4DKK8MoeIX0/RQ2caPMpHNqBSYm
	 tee4G8yLY4hMZ4hHkJiVKHifXjWLMetUmqneAYAmTTKMq+vKVrPPNWncpEiAnsqVGx9lz
	 fcQESXXP5+GBLdQcMHmd53Zd4obtds+HtrLDL+HOtpWiQkkrnTH3mat4V201mTpdLeNue
	 UrW2QqNsPrFECQG12EWSGLT+zeGPCLkStQTlUXoehrB13HNTftEWYFeF5/X8sjFxJ7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L3kFAGNr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961552;
	bh=9pzt/GT8K8vRRitsJD2q8qZPdCMUcqhg79QU2zzBMaI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M4chabB+6HhIsHLc6DLkBEI/DwqH0hc4F09z9c29X2IpJzgFW6ZXH2N7NOv+bKLCQ
	 lfDwu6H7P06/K20fQC4uZMTYVgGuOzzSV8MH4m4UKnVr4cQkQLM5tiAffLIvUJK1GR
	 qpIKLh89axWQUqxt28bToK5LPlzZNxfqblazqghE+Jbz0OQg20i5TLPBMU++8LLQh8
	 IeK90lda1AoUYkoi+z8kP8+Bc142C8/QxQbR5PS2pbQ5vuPyVVqonhgS8K2RF+3Wfw
	 lOxwya3KNjhZiFwJkdGwml2AqW0g73Rcpip0BSBuGtPn39t0zTVJev9UHlxWWmvJhr
	 CsJdpim2jCD4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D18DC60A8B;
	Tue, 22 Dec 2026 17:45:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A2CF6352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9433D60A68
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6s5kK5FFncmm for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6CEEF608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L3kFAGNr
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6CEEF608D2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vmxQIdOW4Wdg3vmxeFcE; Tue, 22 Dec 2026 18:45:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961547; bh=auxeXMjK4XZQjD+h7sG19TtHNnACDSeyOEF9IvJNjn0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=L3kFAGNryhMknYauGFgxe+2sJo7CYISfkHQjopFfcQUjL5N19fMg+Ic/I12VtrZ1e
 1RIEuNIebKjWtcGDxtNc5SdPoUjFB1R8gL3Fx55NRux5RTzNlqo7y4hvmeEORA2qlw
 KZMAn7s8Ae9Plw8eC/NxhTNiud73IWjP1qdj3nxjZ6toFmQvUsJeP8IVKiM0QTCVdr
 UzaU3p/fbEoyXSInIr1fGppRMCgAXZpAcySGl0MagBb45OK0iwWkdPfoidLGKTicE5
 DYBHQuFgBoj9fwaMWdNSUmPIbmOAqFBnlJKfwN/GKNyMPqEHCqKB7w/QU7sww7MBNk
 BIDJGZ2IomGqg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:46 +0100
Message-ID: <179796149651.934420.10921367322185065964@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029072844.511701-1-yegorslists@googlemail.com>
References: <20261029072844.511701-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfErJW1JgfxcIhsSeOge4FFztQkhe5QvN/nfzhLBh3khjpimObs4blVUHYOthDaSLj3JwwCHLTpSbYs0SJkIXuptgWTvkXvG/jm94xukD7KMy1EbPOlBn
 qvxpp0o+vBqtaJTQNceIaguV++vchWNaWTsVrq0QHR9sSsmZG3IYOoSh5UqWp32Acr3YxVVM8omdMjkyJ5tvSDU65ToWzh/1jRnJdR0GqWxWAZAUuycdFlAE
 ggdXAYhHNjRxWoWHtUQePddSNENqeVqFIqvPjT2I40ieh/n8QMOl2mAfYOYzcySGgQqYSL0x9Ke2oJ6XZR1EDg==
Subject: Re: [Buildroot] [PATCH] package/valgrind: fix build on mips64 n32
 for non-R2 CPUs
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

Hi Yegor,

> ++FLAG_M64="-mabi=n32"
> ++if test -z "$ARCH"; then
> ++  FLAG_M64="-march=mips64r2 $FLAG_M64"
> ++fi

I ran valgrind-patch and checked both n32 paths in configure.ac. Both
retain -mabi=n32 and only supply the mips64r2 fallback when the existing
ARCH check finds no ISA in CFLAGS. Enabling autoreconf makes sure the
configure.ac change is used.

I haven't cross-built Valgrind for MIPS64 n32.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
