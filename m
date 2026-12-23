Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA193606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TDSmpUyJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A5M48sVF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A77DB40C5A;
	Wed, 23 Dec 2026 22:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWW40cVywYQJ; Wed, 23 Dec 2026 22:58:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CEEA740C58
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066728;
	b=kPeoD1+jOtalh8jsBT16K2YigwiDO5DqtUTiKOz9YMNu3Y0TqRIU6bwAHDAZvTyrLJxU
	 O3DKHcxeBLx9MzCzzkTp2txQZPTjIoxVB+gOLtAnN3hsoNymPOxpoosY3x2wLbCOjWCO8
	 vupdc7IrowROwRNu3e9sbr8Zpmit6TywAvWtp1sMWI7ApFM2lYCudcgiJRsIG5IWb0Gmc
	 jBXnV//yPhksVVeUD2gdHXPUydW5G7RJ8iSgZK03LYPI8XMMuih7i7QLh6QmseTXCWwWv
	 +8cmrlGyl7Y3oLJd6DMrHnIDD72qFO3EBUyNLWQxYdiR1+j0KYSMYnBwt98WkcD4lBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EL7+9BaQHi+wbSOT2sbQGPpbLicOg+WTcK1eWPU53CE=;
	b=d8sxZkWsJcjyxNH3mVkjSOxaUBrbRPwueu0dsUVaxml5amrlEf1ZM7FbUguaV54T+zzw
	 +EnWZinP/w5qB79hn8zqx22B2+cXiJ4uEYlRZYF2QU80VHVuiFJw/D0iahymda/j/8Cec
	 Py8fLasAZG1/XfHlzShrnD/X7oykHsNIgRkV7ST6XNmNVPG2IRkEmkLrtSbvpBhrEw+44
	 fSGr1GZrw1ukZu/egvJGwNRLt0n2hHa2NJrym1d2ywJCIAYGZ0KO7pc7G9mpTcZieL7so
	 X4IOV5sID0VMcE1hE4gCB2Clq3BTg3+Id/G5hIDl6FTEaWm5t6mv3VrxK3Oqzurvdmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066728;
	bh=EL7+9BaQHi+wbSOT2sbQGPpbLicOg+WTcK1eWPU53CE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TDSmpUyJNf4Ts+Te7Zb/hPoDISuXqfkCxp25ZL9HWPzpedgpQvNnxitEgt2KMBQ0/
	 62q0Xw8X7v3wSGKp1FjylV2W07iWmf8W8C2vaNHuf9+9r+HKo/fOj3iAM1PX6e6OTp
	 eAcnniJUXFtdXSLQ6f58Z9YNavi2BOcp5JURiQ8kVCe5jvjCySHYfYtjvP4R2QkYJw
	 I4ls3pWXqAl69fC5XY42RFrTcteGDRsOlp5N4RGZ9E9lpwiXfI4i5rKGZRVqblBAw4
	 Igo7jIdi/VrjDOcR1tmULnKl83so9hx9rA2xp1KfXJ/Otr4za0xPa9ojG+x4RGlQMD
	 Th1ioHLXIumbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEEA740C58;
	Wed, 23 Dec 2026 22:58:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 10E632A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0312C81094
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3CLKiPFJqkRX for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1C2EE80B88
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=A5M48sVF
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1C2EE80B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIBxShthFSE1gVICxPwid; Wed, 23 Dec 2026 23:58:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066724; bh=1nuVx5gHij6ohIf+C6h1lCipKeatEpo8aTnF35Bd6q0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=A5M48sVFJSnRI27LOpFpoEstfkMQ4VWteBd3pQhtYeMOQi+fDqIygDDgOKU0/UU5i
 5ERZL4i+2HMNQEU4S/Mt+FXTDlM5np3y/YmZBXyQvNpfYiI8XYErSUqIGJ4iY0bvij
 fwjOaTQyAj+WTzKOrRZ/U9n24LWpj4em8QEgFvo8R85Id+M4wHgxyks9ha2u2aHmqu
 HiIfb9S15mLSLVg6wBcS6mm4wLfAsJykHptIS2Y9Z5oekP3HysuNhDOzwcYLFw6k+9
 r7UnLQlebNLrnVtxsBw07Fay3kuSw3ky854ZfIKuNpIqUxDYTriNPAMYU2JwECEuqJ
 UAU4u0B4hUbkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Micka=C3=ABl?= Tansorier <mickael.tansorier@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250422141943.51161-1-mickael.tansorier@smile.fr>
References: <20250422141943.51161-1-mickael.tansorier@smile.fr>
Message-ID: <179806672475.962175.16526545964425146897@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfL74rfRdoQB/dl8/VK+RdbsBzJUjR7EOYFwPprzBFXA4ZtGVjsdPRLSZjucvQK8F5kL5TVXEsHulsQkXCccAmSPr9haOfWkpNJLpNOw6X7ikVz5Z3/n4
 jaysxK7dxmsW+rn6VKs5HHSK8Y2lEYX0lfGTG4Cr7HamguZI1YwqtKYsY6Vka9qqUPZStUnEN2BgJ7hc/ChZ3tqN7oqlcdKCny3GZ1ceRvrjUs0/7r5F8+Ip
 1XjcAoCdQcP1qfFHz2bK99ITny2jI3Yt8vZS1y+3Taw=
Subject: Re: [Buildroot] [PATCH 1/5] package/minetest: bump to version 5.9.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlja2HDq2wsCgo+ICtNSU5FVEVTVF9MSUNFTlNFX0ZJTEVTID0gTElDRU5TRS50eHQKCkkg
ZmV0Y2hlZCB0aGUgNS45LjEgYXJjaGl2ZS4gVGhlIFNIQS0yNTYgb2YgaXJyL0xJQ0VOU0UgbWF0
Y2hlcyB0aGUgbmV3Cmhhc2gsIGJ1dCB0aGlzIGxpc3QgZHJvcHMgdGhlIGZpbGUgYW5kIE1JTkVU
RVNUX0xJQ0VOU0UgZHJvcHMgdGhlCklycmxpY2h0IGVudHJ5LiBQbGVhc2UgcmV0YWluIHRoZSBi
dW5kbGVkIGNvbXBvbmVudCBhbmQgaW5jbHVkZQppcnIvTElDRU5TRSBmb3IgbGVnYWwtaW5mby4g
V2hlbiByZWJhc2luZyBDb25maWcuaW4sIHBsZWFzZSBrZWVwIHRoZQpjdXJyZW50IE9wZW5BTCBH
Q0MgOSByZXF1aXJlbWVudC4KCkJlc3QgcmVnYXJkcwpHaXVsaW8KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWls
ZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9idWlsZHJvb3QK
