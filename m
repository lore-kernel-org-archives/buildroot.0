Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55509606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D3Md763H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SfiUdJ8W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3044260698;
	Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sERnvsuzraRp; Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6A21F60617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315630;
	b=WZ+x+RXMZsUlLi4pUOa3J2vL2t2waE5Ct5NIZBDKzmhZTvhJjHXvWt4TXHUz8Wq99Th7
	 KQ7YMtV9ppqpKQsTlA34VUlbM8z0vaD5LG+IUNkUmAQDrkB52EbClBLAGbbq4CbiRCrBH
	 /oXCfu44l7ghZuxB6C8U1FrzNrT1JNi8nXP6QQiGPvMCwD46S7W45LeQ/GhVFGWNzFRiP
	 iz8Kl6+CZl+FV/IazyogR5Xxu4FxwM6i/6XwbNpDoqtdiM/uhgQYQpAQ0OSGpgZ65IZCq
	 vJ2WQrFQ52yP+ja3WlFH05MpLc2HsWya0ZJAR3kqJ3BZRLqFIDSWcTmyVnIRXL4RqCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0vRMAALjDt8+MQTZknTlQzIy+Tcrytfsabf++m9CwCU=;
	b=sN7jT7shccRw6y6M6O0co5TeMlyI+ZfwsTyQse5h0kVFci5ir5sDHv980nhhpFxQ6rtW
	 G2asn2FemXw6cuTwtUyqsg1AtUtMgGNVfkQp469KMIeFuRlsjxZM/AW9IejpjZ8o2Tk8D
	 QyAqv3uVagARDkNegf/EvADx2UdIv/CFlQ7d10+ZwfA06OWc9aQcMKEyH27GijUeAhw46
	 Ef77S+4+RogPpntYD3Q7NfRRbvDOFRL0Q0xYf1OVil4judBC/TBuvrGai7SP8dETw8Twq
	 bm6Y/gRwSaBUYlBhUEjvobghNeIH2fBIOg3JPGWp3tBtLJC64ro5tLZmfFkhMm2oG4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315630;
	bh=0vRMAALjDt8+MQTZknTlQzIy+Tcrytfsabf++m9CwCU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D3Md763H86JpTH0dmzk+YBdMX+2wzu+xqBkkPt/AlOdr2xPDx6CUl0JcgNKXHD57O
	 /eJCJEOdOXsxC1xFi0kSbM/0rC4YOp7kHzEfsMWDZrzqzjK30xVWAHJvPrkpLOAh8T
	 MK+GwHjTya7/WIlqtSLYoVzsgJASdRD7IV0Pw2EApNNboOAycWdXDC7qjTyAKnH55y
	 2Uyg8bZUXUioxM44urMFRTvCO4A+0mS3g/Nsiz9KvZ1jBN7FEpj2FxXa1lSiav8vgo
	 v3kH2KyJUXz1o7Pl4+LKS+1KOEm6NyXg0W9SzVic3B/CkOG66P/RTORV+5KmFMz8p6
	 qmYjVmU9+y/Gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A21F60617;
	Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ACB7FD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9F271405A5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6oX6d4yTpllF for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BBDA94059C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SfiUdJ8W
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BBDA94059C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2kx9vAxct6mhY2lxJEsM; Sat, 26 Dec 2026 21:07:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315627; bh=uq7+UouIko684d96cPA2fVHpGiTrqJNyiyeaNO5SvY4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SfiUdJ8WU181bqaoU5hBycfBzyqGtaLffLrJgFAnxPpbZIAUQlghfbLh0Lftl4eWV
 DyHQNrlKbFUmJweLwwI7QHS95jSIGRk+uxZV4LyBU3T+/LwNv2VTSnA+HzZRcmWHtT
 0wcNdjFKWNMFKSvyQxmv9ci0POMCJm08UwpJqUjo/l/WcahkwTfCEi99ZWLHDWF477
 We6f60vUdWC/s8aQAkUESdNhW+QG0gySG7mI6eriLnJ4GN+c9JzcIg6nyam9ksuAzn
 8zzOZZ7wJthnbr3s9cBxoJeT+p3OllbL5Vh+ZU1knQOnFETIuYCgotwIZ/pHlXEau1
 4bOxgZ6McVpLQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, vfazio@gmail.com
In-Reply-To: <20261124085924.2250690-2-angelo.compagnucci@gmail.com>
References: <CAOrEah6tmVYxKe4C0N0GV2YvaOt22uPaRCFB1scc01ezwtBetw@mail.gmail.com>
 <20261124085924.2250690-1-angelo.compagnucci@gmail.com>
 <20261124085924.2250690-2-angelo.compagnucci@gmail.com>
Message-ID: <179831562731.1338684.1059642027401744381@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHQJmzxbEfz5Tp7pBjKIQ3fyRlTyPIpiABywZal1xNBabC6DuxL0je7Wa8eCthqcEHD5xSs9gwJpJWDNGKE3JsertXMKVpbIsn243UbaYQdWFDSKaS2F
 MzxxAkA3Haba9gblWGPCB6Q3l+BlYUmS3TqjaY34bfYPVNHoxezdj1m772IW62IinHRazkm0Z5A4jtgFtHHXGU4fkP6knBong7pXQS6UQbIgJQk+JqzXBnLR
 lunbvMXoVQv4BbzgdX+sTHDo0glozt6TaNbULuWEu//6vHQybl1m7svZi2DeI5JcDahPEbXB9kiXQTjXEPvOPQ==
Subject: Re: [Buildroot] [PATCH v2 2/2] package/elfutils: drop the
 microblaze workaround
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

SGkgQW5nZWxvIGFuZCBWaW5jZW50LAoKPiAtaWZlcSAoJChCUjJfbWljcm9ibGF6ZSkseSkKClRo
aXMgYnJlYWtzIGVsZnV0aWxzIDAuMTk1IHdpdGggdGhlIGN1cnJlbnQgQm9vdGxpbiBtaWNyb2Js
YXplZWwgZ2xpYmMKR0NDIDE1LjMgdG9vbGNoYWluLiBNYXN0ZXIgYnVpbGRzLCBidXQgd2l0aCB0
aGlzIHJlbW92YWwKZHdlbGZfZWxmX2JlZ2luLmM6NjIgZmFpbHMgd2l0aCDigJxzeW12ZXIgaXMg
b25seSBzdXBwb3J0ZWQgb24gRUxGCnBsYXRmb3Jtc+KAnS4gUGF0Y2ggMSBvbmx5IGNoYW5nZXMg
R0NDIGJ1aWx0IGJ5IEJ1aWxkcm9vdC4KCkkga2VwdCB0aGUgYmxvY2sgZm9yIGV4dGVybmFsIHRv
b2xjaGFpbnMgYW5kIHRoZSBjbGVhbiByZWJ1aWxkIHBhc3NlZC4KCiAgICAjIEV4dGVybmFsIE1p
Y3JvQmxhemUgY29tcGlsZXJzIG1heSBsYWNrIHRoZSBzeW12ZXIgYXR0cmlidXRlLgogICAgaWZl
cSAoJChCUjJfbWljcm9ibGF6ZSkkKEJSMl9UT09MQ0hBSU5fRVhURVJOQUwpLHl5KQogICAgRUxG
VVRJTFNfQ09ORl9PUFRTICs9IC0tZGlzYWJsZS1zeW1ib2wtdmVyc2lvbmluZwogICAgZW5kaWYK
CkJlc3QgcmVnYXJkcwpHaXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
