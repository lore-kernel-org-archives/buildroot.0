Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE994606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i8I5EqOM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ddw5C/Wa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A67B140B45;
	Wed, 23 Dec 2026 14:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id txpt6AphFu7c; Wed, 23 Dec 2026 14:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E6E140B21
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035034;
	b=RcOtCPAt/K/lSRHX7BPCtQtxF2EvR3i7aDFwajt8Fs8t72EMB0YjRkeCakGJ9idKdzX/
	 2dM19KiDDDCy8rOjfmAKEM7Cj/ZOTZTvHR8e8FqbGHiWn0Vw9wOU/oSpRbAAG97PgtzZX
	 Uvfn3Nxx2q9Q8+SWsL1SvZ1Ofm1ZGRfB88+JYOHwT/BfIy1PqnYRYz7qfDua8JGzu9Y/C
	 o9XF52cgm5XwKK5+hHlsU4fVSZsX4XCH1gjNiGu80C/RGNiusrWg9IQMG9/Ehq7gkUTpH
	 rraeRqhGfe0zF9TWlcqsUVLsq9Y8Nwb6F67CpacK8L2cgk47Yu84PYEL6va2UJoBXJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=viweymQX8n9jf43cOJYp0pnxnB4aMWSXxicFyU67iGo=;
	b=JpEJteYxxmXLEaHH5AghINZLfnwKIgI+DjdXwpalgIKp4G3m6gWVe7eD/66G+27GVM3t
	 UE+RVYByHzlC1ITvuB0KbCPCp+4M6O89CkauKNRzWFOBop3CxCdG2+sVIqOuDmhE30qE5
	 7rdJrJXZzYKhi6a6mmzttYV7JMvgFpMCpnP17ejTjnUiZX2BWUjqdAAyr1dGiRlyjv4Io
	 MmyVj0dBqJ3Y+Kn4kyJTyUp0+Hv9hqlNHtv+DpOqAIZIwXcDXtt3WYRNMVHSotdhjPZJ2
	 VUVbK5wn3wlgbokkEUwwVs5rsYZQk4ZGMWuSy+1jk1J9p1slTgrJH6Ex6FzDqxaNsKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035034;
	bh=viweymQX8n9jf43cOJYp0pnxnB4aMWSXxicFyU67iGo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i8I5EqOMHcOOzc7Jr+BepeuKFAzhE3dA6eqz7Wgw186Bwiq9iGcLW0GEAnjTZ9+gu
	 2ppGQxp9BGPTr2cd1Pr5aHwL8uc4a7sQBhakhrx919J8UxvAcVg2IJZ2jDoiJcLKYI
	 uEJRRWvaT6xnEjUQsib6xaQn9mgXTNU7HPNcB+OXCSVOm1QQnsEdZa50oax9NKk5DP
	 ngwEll6gsgnEnVkHaAsXmz+YX3Xo+ViNGnulPjm3S0vD5edUxTM4dACUUUTgmJF7fW
	 PrNYlFOiAjVfLqbRI2iABUhFDgfSv5NaCUosgxuSstTAOJZAO8F72HwbJswMhMMUqH
	 U1JxQX/ieFDqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E6E140B21;
	Wed, 23 Dec 2026 14:10:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 59E00330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3FB4860B31
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MZoYZhtrSpBd for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 18A7D60B08
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ddw5C/Wa
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 18A7D60B08
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2wxWk4nV5J9gN2wxGkLy; Wed, 23 Dec 2026 15:10:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035026; bh=KdyeNQYqK1llMPSAJz3kZiuajjbURO2aDBwk57wjfg8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ddw5C/Wakpbb+cEosimP6tlDmixX6icVQLobwKC2qmK1v/VKldg/QftzMOFezAnUS
 4hRDt1VwbCukqsrsXRw3L6nmWL0yECyetgtkM0gGxuRTe1yutlGByfBVwLWVufadMR
 GNEfjf+r5XNGVy8Eto4nZJr5m20gr42F7xelQ03JlmzQSgFzB872fXZQs9o7dwWffT
 j6dznOmRW0AP9TtZuz3xIuQ35dJucF6t+X0l6qV3B/A1NzsA4s/oSJrRCUfdDA2riN
 qMyuTdRwCeIuehPXY595cVwje6iBQK06vwMyyfcS94CGXZIfKxFQdurJSXvAn4HCc6
 XbpVU+zPievdw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Th=C3=A9o?= Lebrun <theo.lebrun@bootlin.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Daniel Lang <dalang@gmx.at>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>,
 Valentin Korenblit <valentinkorenblit@gmail.com>,
 =?utf-8?q?Beno=C3=AEt?= Mon in <benoit.monin@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 Jimmy Wesolowski <Jimmy.Wesolowski@mobileye.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Wed, 23 Dec 2026 15:10:26 +0100
Message-ID: <20261223141026.3536342-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260828-xdp-tools-tleb-v1-3-463c25b5a99b@bootlin.com>
References: <20260828-xdp-tools-tleb-v1-0-463c25b5a99b@bootlin.com>
 <20260828-xdp-tools-tleb-v1-3-463c25b5a99b@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJlVP1aL8Ck8AGXP03nFW8dzJru2Wdo0FDlkP50ziZNCTFvv42CnEHXbw4WmS1QDfqPXvjyzjjEWzJV7XWqphdCspOEJf11gwkb7CDHYUCYuLLx44PqX
 Gf+9q87NrhaQE0VEmq1EMGRBTmcyZRk97nmtGaYdNa4umaufOorpSmy1TS1+myCr5ewNNGlXccGWgkRaST+YbLKVkTaa7OtBULZVekFyn7r3JWUc6FjqE5nJ
 JJutxmxVXUF5szd11QjpqOUWH9KzVb+sK/pNlvJf3DO92N2l71WtBs64j8KRz4Kz9onkUy6RJmvjRWA62yMkjF3cT3sarNZrz2Yzkix4DV0MhWclluADfPXH
 bL0kvOa43/578oOTTJ2UoCuGbzqcwOtmr+UbORZa7aMg3/1StUT5z7q0RBXQ6FIbq7IUYJEpXOgPApbY9k7ov4gJQWPZTNGKykeQaCYUykJAU1LxFPJV/1cL
 VdpyIyTJYqQBg7zz4xNjtSfRvbeD88kQpvwtXvj78l1bDLLx1FilYKsdhZEfgLnq3PGxNWl7f7q1hRrnMK0saRHPzmWgZELuFcMYGizuDEQrRUxoPjeQtwPH
 pWbaTJJCGs2fEW8weTJY131FCpK5wMkt2ofn9SgXhwU1oRh/oAImj3mSf2gofRXxzg+huZlOyZxHtvg3DIqRhk/1iPJ7+psjw+IBuBVn75/Ueg==
Subject: Re: [Buildroot] [PATCH 3/4] package/llvm: add option to build the
 BPF backend in host-llvm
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGjDqW8sCgo+ICtIT1NUX0xMVk1fVEFSR0VUU19UT19CVUlMRCA6PSAkKExMVk1fVEFSR0VU
U19UT19CVUlMRCkKPiAraWZlcSAoJChCUjJfUEFDS0FHRV9IT1NUX0xMVk1fQlBGKSx5KQo+ICtI
T1NUX0xMVk1fVEFSR0VUU19UT19CVUlMRCArPSBCUEYKPiArZW5kaWYKCkkgY2hlY2tlZCB0aGUg
ZXhwYW5kZWQgbWFrZSB2YXJpYWJsZXMgd2l0aCB0aGUgaG9zdCBCUEYgb3B0aW9uIGVuYWJsZWQu
Ck9uIHg4Ni02NCB0aGUgaG9zdCBsaXN0IHdhcyBYODYgQlBGIGFuZCB0aGUgdGFyZ2V0IGxpc3Qg
cmVtYWluZWQgWDg2LgpXaXRoIGFuIGVtcHR5IExMVk0gdGFyZ2V0IGFyY2hpdGVjdHVyZSB0aGUg
aG9zdCBDTWFrZSBvcHRpb24gd2FzCkxMVk1fVEFSR0VUU19UT19CVUlMRD0iQlBGIi4gVGhhdCBj
b3ZlcnMgdGhlIGhvc3Qtb25seSBjYXNlIGF0CmNvbmZpZ3VyYXRpb24gdGltZS4gSSBkaWQgbm90
IGJ1aWxkIExMVk0uCgpSZXZpZXdlZC1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRp
QGJlbmV0dGllbmdpbmVlcmluZy5jb20+CgpCZXN0IHJlZ2FyZHMKR2l1bGlvCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxp
c3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21h
aWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
