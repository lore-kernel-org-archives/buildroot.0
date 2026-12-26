Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828EB606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oRcdCyRP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L8tWpHb8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 625F880C8B;
	Sat, 26 Dec 2026 15:44:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v-sP1oXjUTbG; Sat, 26 Dec 2026 15:44:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A35E580C92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299887;
	b=D5S6ZnESbhoFj7eh89r7vPfIo4RQWlcZbAcJmFkMbWd8MUFcKN4W35kKCk5XC7OUUklr
	 vhCPxCgpfrPcYiUv97P3Xa7qZSZl0s5jM0l9PCFkFjOQejEJcgL00PWczLKarWm/6Vj6D
	 9uuE1dgMXS4C/UvATK/wJc1q2Up1quob+DSBI/w9NgQaOjjrmF+KokoM0q5hgl5pjEriS
	 HUqTPUEKscLnALsbWcV+cFCQBRHPUhtFdfMFUFUBjwOr/oHH5UMMyutSekvpUppflEwMF
	 pKDxdGFxCptY2IwMNo1oq5dtxULVl1XvikTzKzRC+t2JxF7jxG2ChxhslS16e9mc7nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299887;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VYOdFwOhFE63eByCa3vhK9CeUzaWdtKw3mgJjJO2nGI=;
	b=G+di05I3dNFBR+plPwoQvEtpSlRQL6oXBLsuES6l4fJ+kxsHhdSev0govMc6R3QZf4/i
	 0pW3tyjsYtTheFgCJ8krP4b1SYSDdhCOzpmxp/ijBbG7PnkrIywbVV0e1Z5Ch1G71SIPd
	 h+rvJRl28e6NQ7+WplS8zsGjZkObFKxDB/tuPDkCwsTAfHqwq4uzwZN+75VFYYzNC4ldd
	 L2QRIhqHgyQ2Ob0SxG4q/gEN5evo9o0oso6pBIiZuty1bGjAyejpmubJwkFnUBVjqdSbV
	 9Maw9azU0loSa+eViwuCfKXGF+iK5Wh299xY0fOcZrgZA36GFsBz8IPl2fsjKi3OiOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299887;
	bh=VYOdFwOhFE63eByCa3vhK9CeUzaWdtKw3mgJjJO2nGI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oRcdCyRPX94FekSuNQ+ctLRuDvMBthvQl4k0kneeoDH67S3OqXdZRJHRLWaIky8UI
	 qXtKKSnbVa6VpofDduUw5s7IRvJdNCcXQCOJEHaNlKQxcrzOBGhI0ukNZaTz6M2QWQ
	 Bx4+CSeyDbStDuDHnH2BqtzbPUwX74wtB/BnrmB/43BS88qGHhZqz5FtcowulwIdjN
	 7LWEPHZg4Y3vLL0d/Wx7bddrIg5+CE5fUxwvem1YaiyW8SQ948OmZkVWtRBMkt9M0T
	 Cxly6UiygF2BTj6W1VdjiFvT5ML+PbF2q7YbQui6ZHmkbC0hKA+0aw9hNiji1hYQZt
	 PeZbnsMNZrsIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A35E580C92;
	Sat, 26 Dec 2026 15:44:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B83175
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3D32A400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9umO2d79aQ1Y for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 70B37400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L8tWpHb8
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 70B37400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwox8Cb7ct6mhTwqxIZlD; Sat, 26 Dec 2026 16:44:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299884; bh=iK426eLF/Wy4FZcT3log6kg8N5tGGK1S32wnXDT2y0k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=L8tWpHb8NvhLwqh9esAKCKPwt29JBGupE07T8Of8QPRn3AS2bxdFIh+JZXU8h0OCE
 cLpylSR2UXNCh7tkW/LrZXX7bmTEP06fKqmPen/8Do0NvXZiWfp63HMARkk4BU8J93
 6quqkWMlXqGzHw9kOFXmQAk16zVM//Omrk28TH7wAoIjCA8sbF5Spiv0PWK1bCoLZp
 SKUQtlBHPiY5U1IPZXYmZ3ixgbQV5Th/vVNqk9Gd0zjaZCjnUs/GHEJ8FDpKMaO1eS
 /tvM4GayeEY0KbyD+q8nIEQcj3cfms8sig5kxK7raxXJcMOghQGnBvygPgYLULUne9
 RviosxvQ/tueg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: raphael.melotte@mind.be
Cc: buildroot@buildroot.org, angelo.compagnucci@gmail.com,
 roykollensvendsen@gmail.com, thomas.petazzoni@bootlin.com
In-Reply-To: <20261112151229.2256576-1-raphael.melotte@mind.be>
References: <20261112151229.2256576-1-raphael.melotte@mind.be>
Date: Sat, 26 Dec 2026 16:44:44 +0100
Message-ID: <179829988406.3125045.6349608042821892465@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCVF9SONQcXPW8VIkjIhJOct5gZyBXkAYaF+Vo0w/izNfkWicZObrzBxd5+hpbpX3HpWqRNb3x2VL8r2HRN/pGRYU6qU5AtJ8N4EjPY5lULgl/mDWzvE
 yOje1T7eaOg2LsO/4Iaii1FDGkjxD9ACFAa8dkPHJjzEH7pHSnDCaTCYO3M/01lIrd43ug5TfM066CURJxk/5ulIsSkFp94LPGzZfN8sFstJpvKRhhapTb1F
 iyZD0PAU3fNIt1AB+N3HLlHZZ15G56oRha7fpLWp+92L+M0KHieeUCqqYzaiqlImhV84IQRyNQ8qXIx2qNGuGeVW8c+9mYA+hif/a6eXDUb8DgHhkW99AclI
 y4bAQ79AsBs1hMKXq+kCoLEgx3o9LFbUbkg5OvbbmAxbstO8H3g=
Subject: Re: [Buildroot] [PATCH] package/qt6/qt6quick3d: add back the Godot
 license files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUmFwaGHDq2wsCgo+ICtzaGEyNTYgIDk2NjMxM2U4MTI5ZGI1ZDBiM2IwODFkMWE1MGFlMTA3
ZGE5YTNkYTJkOGZhYTA1ODk5ZTMwNDJhMzMxOTI1MjUgIHNyYy9oZWxwZXJzL0xJQ0VOU0UuR09E
T1QudHh0CgpJIGNoZWNrZWQgYm90aCBmaWxlcyBpbiB0aGUgNi4xMi4xIHJlbGVhc2UgYXJjaGl2
ZS4gVGhlIHR3byBTSEEtMjU2CnZhbHVlcyByZWFsbHkgYXJlIGlkZW50aWNhbCwgYW5kIGJvdGgg
cGF0aHMgYXJlIG5vdyBpbgpRVDZRVUlDSzNEX0xJQ0VOU0VfRklMRVMuIFRoZSBvbGQgR09ET1Rf
TElDRU5TRS50eHQgc3BlbGxpbmcgd291bGQgbWlzcwp0aGVtLgoKVGhhbmtzLApHaXVsaW8KX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1h
aWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9v
dC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
