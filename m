Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257E7606A336
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 19:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K9CZoOi+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fosoykSU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F119980DD6;
	Mon,  7 Dec 2026 19:51:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nE1swygvs6gF; Mon,  7 Dec 2026 19:51:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3207280DD8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673106;
	b=iITe2JclWmMb+f5NfYsaJTtFtmwA2Wkb4hH2iCGlcKOONJO1fPQYE3SyQw4W0hXPQVbC
	 VUihA/CEsAGW80gWwVTT0cov1IdzQ2tBpoDR9S8O1UBnCwZIe/K7IVK/dq6CXn+iX5mNZ
	 z0gOSgIFFGQ5Z2GPnWdjaC/XzBTEF4CIpZUPPcz8dt7YoRaC5xozVCu10jnPquBII1yHa
	 u3ov9L/NkmZAXZQ0DBx+MCeXrtCpmGctXmZHLlMBxK/DGoEhARI6HBk33rMPL5ZMeRRmw
	 oLf9d78xSa9jmmPvRA7cxoZrdsz5HlxLpKGaY7HJS+t1CHVMavdJEDkH/yi1y/VyykQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ndDodfZAzCCNZTsFa6bGwsn3rMrT7U8tsIbrpZ5uWY8=;
	b=Zm+cjkZ0utkgrO9l366Nd+a62VeNUdg5QqnH12D3glIYyPYIkAEc8XYoKgnTy2OHDltZ
	 H6XJ4kBqHbOsdH8svuAahfn5Kam36b0JfHC+VXRuwphUUI3zS8icRFDPV/tk3VQIKeZiZ
	 /KIW5h/65PiOy1AOLXrS8ZmE/+uokfeyrcY5gT2U46rgUiHxgmhKL0fZOL6IqWlNiNkOp
	 w+mlPDORrM+hUh1PRvBKh5nNAr1MxkXcYm541wdtBhZ89GoCqGB6T6BbdD3BY0UTiyMTJ
	 F+Zoz3Z+XOYMTsJ0MkYHsz+zvQBJ50BMVFtRoP6C9/GY0eQrblsbd3Z1bKrz5VdHS/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fosoykSU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796673106;
	bh=ndDodfZAzCCNZTsFa6bGwsn3rMrT7U8tsIbrpZ5uWY8=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K9CZoOi+d5ftkUwuoP2GF2t3qnRsNg1L3t0i21pID5CyYvLWgtfr3FAqyKPKy/VOS
	 vIbMbf8WUBsKZs87rpYIEWiLBQZOPHfV3eCGbve4OYxVVOYef1sdLAH/p1hAsSoGfO
	 n2tMrNB4tHq357x1oRPiBxok04WdVkroFC3fH4iMljOFbsvP9RDtFpFILXPB/jwCuU
	 lwrXjTVC5bDIH/nhhXZA8wE1sFfAYgk6oEe748tCq3rM1HUgeJdhuiVLtUHEZJZnCo
	 PSIb73K7nEgSIOtk0vS/+Sb8bRcBEKHwGR0PdLcmRqpQiVyvC1FCZMQ2EpU5PMAGKc
	 VLTFapcJOJ1Vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3207280DD8;
	Mon,  7 Dec 2026 19:51:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 17343372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 19:51:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E896880DD6
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 19:51:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iQr-TBbT03KI for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 19:51:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04FB680DD8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12a; helo=mail-lf1-x12a.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fosoykSU
Received: from mail-lf1-x12a.google.com (mail-lf1-x12a.google.com
 [IPv6:2a00:1450:4864:20::12a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 04FB680DD8
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 19:51:43 +0000 (UTC)
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5c3a86bdcc4so258969e87.0
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 11:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796673101; x=1797277901; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vZYZqHmguq4fqNIOj4V/9j9qNsx1p5UpfPJp08YpMZg=;
 b=fosoykSUMQ35xcCt3QLX0ta6Jf702UPbaFLFXX3FFH6MWcqcdQKGusSO7DNFHXwgRt
 HXH5xZGwikBmetGZXFMD1mc+iwFbt1985t7gPxK25BQ5GHe5yXZUPOGxfQ0b2TwF2ysv
 RWl7ZtkZNIC8eTWLX2FCjnqFYxZQgJ0RlwQjLi7dxQXsu22yJNpb2gcgt9V3SdrTEV1b
 EFJcpPOI6tKI1QZU+kEGbuS7wyyRZy+smkg6wfjLYWKQb5d9dHpf7qDg4IWbFni2Udre
 JqHCooHUipA0pfFMUTI1JWy3QOZ6mXV83u1+MDlWfANz8Ugj3Lru1kDPd/WIiHlT+ktu
 5nJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673101; x=1797277901;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vZYZqHmguq4fqNIOj4V/9j9qNsx1p5UpfPJp08YpMZg=;
 b=OPZduG9YFh8Z1fU4hY6dPTz+ETzh0S7jOkd20L1egFZmg467wh5gE64C5lMIEU9Oo+
 FOr4+NAxOQ2ff7YgStYczetdPP2yipOTrs0XFweindzfQjujekPq2vEcjpsVlabPc//k
 cH/tQfQ11iIVu3LV5YWAHroNAjUT2l3PZOMQV6mxPgORnVbf/EAYcilaEi1Xdx4yrQR0
 VVpQ6TQmCv2AjFSws2t2vMokGCh2gekjecEnybuCkGrdzVu7IVI5yIJXxXkFsgTAyVmB
 TD2sfWTUGsJmgNQlg+DY0hautAjJ99r90BowO9lmpiLvGpWYfqUYqRokXiOScKviRWVn
 K8Lw==
X-Gm-Message-State: AB4q+uGEVceU2NYMynJbh/AHE+x6ZWuHVWfGhEei0wm8yO/IShrAaJ08
 lMEX1DYXdQCRlK1nD8vCdUaIa8Yiq01dvt5VMWn+wJXYW/7ud78aQGYGpaInbkAycfzPluL4AHR
 jlOz+sKkWiZW1utMw9U5Na6LYLqIJH48=
X-Gm-Gg: AZFdTZf0w1kD97+Nm3bX/z0Q86EPwECuXEMj00La4Zzf22QYXzhHC8sp6ch9Z2raydR
 UGX4ag6fPANGryQ+WLBXZlfkbBzaKqpGCetc4F3/AgFG2usCzVH09bOWurw4sz7gOpwHKp0f2sz
 c3ohiFITr9ztJ35YTVmYJ6oLSqJKZ9lV622EBAJFwYKuC/P+qlMhhERwxnxjuzacWcqKbl3U9m2
 cXy3KVDmQhPsZ9CTwlcbE2lTFRbnyPKwGKcgHa18n88usSfK9BfDXfGeHI/tTOL79/bRoBQAbVa
 nc7wUZRos5MharMyr9cspPhIbzdteBXcbuvj7zEt+p1GCs/MgMJYb79RzE0wTht4liU4YKA9BD8
 s3Hqx4fqXvTL1Oa0TWFUzb0m1ym6zbYIn4pxw3+xasvfH6LPn39Xrb8TSr7ZZxbBCBNv5SYTX0O
 4ql4t1IBqIOVM6LiGmGdcCD0hhB7A=
X-Received: by 2002:a05:6512:39c6:b0:5c1:53bc:cb65 with SMTP id
 2adb3069b0e04-5c38619b671mr3221173e87.52.1796673101156; Mon, 07 Dec 2026
 11:51:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 16:51:29 -0300
X-Gm-Features: Aa3M54q1luu3d0f_1KDXbmCLkIPrNsRGkQLyDasQy72ulUQQJLmL5Nf6l-MD1C8
Message-ID: <CAOMZO5CCnMK5=7_zxh4QX4ZRocpBkVM5gOqMUzdeMS64msZabQ@mail.gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Jean-Paul Etienne <fractalclone@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH 0/4] Luckfox Pico Mini A and B: new
 defconfigs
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5nZWxvLAoKT24gTW9uLCBEZWMgNywgMjAyNiBhdCAzOjEy4oCvUE0gQW5nZWxvIENvbXBh
Z251Y2NpCjxhbmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29tPiB3cm90ZToKCj4gVGhlIFJWMTEw
My9SVjExMDYgaXMgbm90IHN1cHBvcnRlZCBpbiBtYWlubGluZSB5ZXQuIEluIExpbnV4LCB0aGUK
PiBkZXZpY2V0cmVlcyBmcm9tIFNpbW9uIEdsYXNzIGFuZCB0aGUgcGVyaXBoZXJhbCBzdXBwb3J0
IGZyb20gVmxhZGlzbGF2Cj4gTGVvbm92IGFyZSBzdGlsbCB1bmRlciByZXZpZXcuIFRoZSBVLUJv
b3Qgc2VyaWVzIGZyb20gU2ltb24gR2xhc3MgaXMKPiBkZWZlcnJlZCBvbiBwYXRjaHdvcmssIGFu
ZCB3aXRoIHRoZSBjdXJyZW50IHNpdHVhdGlvbiBiZXR3ZWVuIFNpbW9uCj4gYW5kIHRoZSBVLUJv
b3QgcHJvamVjdCBJIGRvbid0IGV4cGVjdCBpdCB0byBiZSBtZXJnZWQgc29vbi4KCkNhcmUgdG8g
c3VibWl0IFNpbW9uJ3MgcGF0Y2ggc2VyaWVzIHRoYXQgYWRkcyBzdXBwb3J0IGZvciBSVjExMDNC
LzExMDYKdG8gVS1Cb290PwoKVGhlIGluaXRpYWwgUlYxMTAzQiBzdXBwb3J0IGluIExpbnV4IGhh
cyBiZWVuIGFjY2VwdGVkLCBzbyB3ZSBjYW4gdXNlCk9GX1VQU1RSRUFNIGluIFUtQm9vdC4KClRo
YW5rcwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWls
ZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMu
YnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
