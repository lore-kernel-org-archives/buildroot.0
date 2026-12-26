Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7050606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aouNAkov;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OQxWC5Jx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8325160617;
	Sat, 26 Dec 2026 15:46:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qs7zsJGtm-bO; Sat, 26 Dec 2026 15:46:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D0C46061B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299961;
	b=L7471IQkB+VGL0K3Zz1PLwV0dxGipMQytyMiy/tQ81WFctMZoJ8qRncegRWVYeQt2IiA
	 boAyYt23pRXb07ZXtPcLW1cbR+rKSzoMD1tM7Ypa5sZ3otIow3ImrrmiC3zc+kz6OSvXc
	 lOyXmNWft6++RVGPiw6OWwTt1vOFZPc5HhshJNdjo9YeZlKiPIpodxAdB4e4C4hW44yTN
	 ks1PEgOpEAH/MacjHhhjwn7UZ/5UyPn3FA4BIyIMBBsw8qf7pzRZMmF+fXpxUGMKbE1AC
	 5KtQ5JIaaOJH89B27Pozm0HaayiNkvGN+B/fPdvEeUOH5BHGanwcVoD21x8S3paEoww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299961;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=G7lT7smuxivo+qjLp/4yIBWpRNhBVjeXEVT9Lf4xCaM=;
	b=ZAsOtg2baYY4gQ7x1z/97bUKBZl7J0XsaBOoTP8/AftZWVbv0KvXhF7fILCNptNu+TUg
	 Lj0sDhKXNEw7PIvZfbwTfUjtA6i+xyaMTrw617XPphYPacKhdBeuUwRtboELrRrO1TLhn
	 5HM9SCSdR1GvlR/Y0ynKrAUyhjRwU4u0mE+YuWrZ7rYDqM0kiZRSIGagRqBGb6EmtuAIR
	 Hen4zfFyLgsDKvBY/pMEHwlaGUR7bvuvDEnM7wXyqShodCMOHnq42BCsPwhHixlJNbdr1
	 VuywvQ1Li8QKRamUoAMLtj1PUGqyNr2Uxu5qI03sCXwNzncZzNg/WQWt5KUfV5q/0Vw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OQxWC5Jx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299961;
	bh=G7lT7smuxivo+qjLp/4yIBWpRNhBVjeXEVT9Lf4xCaM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aouNAkovLKQFSEQnuUOoX+XY/s194v8zdzROoiPeppz+v3UeqEx4kTUzgjxvHjCwq
	 6NDw2U4s2Cb7ejXZrh/ZXsZltmiZdfza3T4UHt1R9WdEBzxhZ6OCreD8NEO+Gi/iLe
	 +fxAo9fZx6mN2z5Zxx12y9I5i3W092R9C8KtUptvYC63gsqTs5FSSy955hOjwKskqu
	 7/mhYukI3Ph5d6Xb/yAMmN/c2bnJqDKmQx9skmncaiMa/uazhiic/+FMW0wOlA9y5m
	 +AY2bKCZNWQ4yJ7VbLyD98W8LUE73EYIZzTGPgx1AbR9XDyqEs7GrtWM3hBfAoFld+
	 iq0KCr9ZpdXLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D0C46061B;
	Sat, 26 Dec 2026 15:46:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DDEBA75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB6576061B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2o71tI1nCYIy for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E9F2B605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OQxWC5Jx
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E9F2B605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxxx8D2Fct6mhTy0xIZyg; Sat, 26 Dec 2026 16:45:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299956; bh=7ZopLVREFUEa2jmWm6as6pywsYdYrEOtjHLjON43qW8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OQxWC5JxHr6eOHQ1k7sLEKSEy391zxF8hXllGvUH8KU8mL9wyG/CeC9s0O2Vauw0v
 EC80CQOpdXjLYl+KcKcqGdELoAT3Cx7xJcObwsw5VbNjVcf9JxWpZrNJ2GLrw+gwq7
 ThOTBiti90+ILsuNENyyjgOqczH1Xn9cBuIzrnRz6B+y1O9A2HbE4btPZpLCoWqWdL
 9a0h+Wuy13xvwTi47ZNkFNZk3Ph+3M1ajHXG6GFL6TFwKap6xrD94v9zM9jHDX60jL
 qA4uNM4t54ymt5uTHxmSttyw6UHIzxElOS8i5QgmNLkwkbCygl6MBsjcA2MdEuvHyt
 w/bPFa5hHdjkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, ben.wolsieffer@hefring.com
In-Reply-To: <20261117140934.2701307-1-yegorslists@googlemail.com>
References: <20261117140934.2701307-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:45:56 +0100
Message-ID: <179829995647.3125045.1619472604088479331@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGBTbOWPiDOXmpMLC0GVG6345KgNHwrkXFJKCKDjTtNJZ6ndWKMmcVexE+g8+k2IyJhfKjTrwdZHAoshdmH4hFaYZ+7pt1Z2oNblL2a6Mdj/kpT+yzql
 y+4QWsGf73Cb9zgHTa/PMoxSpSkKgRp5t42GUfVl97GrwTh0v/E6L+PZMIxWWSfCYuN2ELO4oedaGM1/43VzLntKnyT9LKbZ8oWwNKKvnXCQS6D0MR0sffvJ
 VFNadg2RORhBzwI3KfwAnYi/pX5GBCFiqIxHo5mILX3TXMlVTMU4htj3PkR/XgW29zH8cRPrDt7s0X9S9p0BXA==
Subject: Re: [Buildroot] [PATCH] package/ncurses: fix shared library build
 on FDPIC toolchains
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

SGkgWWVnb3IsCgo+ICtIYW5kbGUgdWNsaW51eCogbGlrZSBsaW51eCosIGFzIHRoZXNlIHN5c3Rl
bXMgdXNlIHRoZSBzYW1lIEVMRiBzaGFyZWQKCldpdGggLS13aXRoLXNoYXJlZCBhbmQgLS1ob3N0
PWFybS1idWlsZHJvb3QtdWNsaW51eGZkcGljZWFiaSwgY29uZmlndXJlCnN0b3BwZWQgd2l0aCDi
gJxTaGFyZWQgbGlicmFyaWVzIGFyZSBub3Qgc3VwcG9ydGVkIGluIHRoaXMgdmVyc2lvbuKAnSBi
ZWZvcmUKdGhlIHBhdGNoIGFuZCBjb21wbGV0ZWQgYWZ0ZXJ3YXJkcy4gVGhlIGxpbnV4LWdudWVh
YmkgY29udHJvbCBwYXNzZWQKYm90aCB0aW1lcy4gSSB1c2VkIG5hdGl2ZSBHQ0MgZm9yIHRoaXMg
Y2hlY2ssIHNvIHRoZSBGRFBJQyBzaGFyZWQgbGluawppcyBzdGlsbCB1bnRlc3RlZC4KClRoYW5r
cywKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
