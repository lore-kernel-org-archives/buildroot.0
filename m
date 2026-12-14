Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF2A606A69B
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 11:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k4A3gNSy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60928606EF;
	Mon, 14 Dec 2026 11:25:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jn5rU2WiiIso; Mon, 14 Dec 2026 11:25:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF1DD606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797247515;
	b=IJxyoARpif8xnHTIdTPFQqnKoLBdGfTsoO54g0i+p+kzK1YDWah/+1soQZejz/TEP72x
	 rSKX7nMgzPz4ni6Y+qboxLtCnf9lsKJuI8FmTkCXhp336iPYBeSIIOgtSk7Ibm27ohB7f
	 LrmhdBjxbcDJg4Zz98DbflWbGPGaCxGFRkyHceG5uxH/jEzC+BUd8sbQDgSASRxUAsXjN
	 pPlmaw7l17y6BVTzV/B0IOTguN89bRtCU8vRrFlmz+aMLsBHQOI+w0NwhOqhdyKhGerrR
	 yo2XxJ5OIU3soz11PsXQ5mbu5X/Y8s3I59XA4nP4AWVxIQvUJaHMCECVt3msdnIkO9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247515;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VOEJ9OAzdIpB9kP/eqiXRyCEOyE/1QYd/9aXbtfQiJ4=;
	b=aAtW1FNXz+5wknnlT5rzsL1kp4CK2TWWwydKSKE340SqRaFr+d8LJ5IIbH/4DYPhyYQi
	 FcC2ac3NPWytPsVzYqBxmaW0rk+uWjj+Tn4AkZ1ctP8hNkUHhaXM5RRzhfLTZk4oMdFq8
	 87/ulzd2kAxPr+qZgjsvhO/z2jsVJVG4NrIiqCPZx0ajPLiKZMalW4s16zvxrykatvhRt
	 qTUKnSogsDC5dXBWbC5vPJ8J1Uid3XyykkYPcXY2dYDjFyg+rkyQmw3bQ8SS8xzR+RGmF
	 cu77OR3NQI6/gCgkdhCRcfxf1fE3aKTPPS1cKAgawZYswAxQ1U7WyZe4Jb4h+kv+yMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797247515;
	bh=VOEJ9OAzdIpB9kP/eqiXRyCEOyE/1QYd/9aXbtfQiJ4=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=k4A3gNSyL1ITfs9ia/Enu/DDVkvO2BGZ7Dy3E0BPdSQrv+44SNORK3UzlZoqSI2eH
	 k/rqtRJST2/glLvHxJ/fpEEyDbsjImepGu0IN+8iiHDOh2GRP+tWUEC8pzBrC9Zc/d
	 iecSgHAhBDZLo1R0pvQIo/8ETbPR8btUJ0cuNpMZzyT0PpWxgrRyle4wnqJzFIJQ74
	 hBsao/4pz2uFTy5bqtQrmjMPkPNY2bYHSwZgLUtPFcqXmK/Imm36T8fi+7oFpmkRfe
	 fs17SSbKvxfqqvhDIdtPNUTFFEfbPHl65TSBtLlBtbZChmtQDhDmxREvaARGRdRG6m
	 FtQzTf+HK3IGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF1DD606E0;
	Mon, 14 Dec 2026 11:25:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 07CBA778
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E23A9606E7
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xJdJxWvJzN6w for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 11:25:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2DBBD606DB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DBBD606DB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:25:11 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so32956135e9.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 03:25:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247509; x=1797852309;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sNkxhgFnUJp4/kwS50Bwt8Tkc1sD4bPuRDzIvMSqOoM=;
 b=ZkzvkkpjZQrQ916Z+Bln1xUi+e7LZTtEn4YVynurPmFICTyuHFthWZskma6NbGT9p2
 VZ6YoLUgrY1MHqaGWA/PJGPidZcECvJhT2juvBLcmeJFQ+IB2592plLOqWVWapu2jjgc
 CGSFcSpTpM0TL1yBLbZcRGngOJDj59qmrkfR3AEGHyF15GaTNORHnYk7ToXgiMLVBflH
 OOKUQ/DDBBs0dBoFpLfGtfxAUZW9PzvJvbNW/bvm0ktTr3zKNfVauaF/FxMAwJIHTQYR
 TBY5usaU7aeCvw9fN39NTL/rFH+KlucPvAlM6B1t6ua8XH9cLlkFJDvg+SZJI15H4Kiy
 7xCg==
X-Gm-Message-State: APuU4Z8U45X1Ft3NxOHwZwzkez3+e7xVMIPNOpGAsCcjTul9SViaZg5j
 9n/5ax0CAfbZ/DCjm+2tkW+BHJ9A5H9oWT3C6iSit1kymKe0WsK7fZoQQAJ6JCmHqX9cpZvNIdS
 Xsp9KrYZ3UJXO
X-Gm-Gg: AZFdTZfZQYAtdkkvT5ERFLz+kwoui5MSk7OXnlhsSHWObQpxuNKeduz7wfraxnNWpQc
 gSUHc2fV0oAefCWNyi0tWq/La2CFudZScVu7pkI7ZYiIxC2QxiRJpRvBHzCylDfGJgtVWHe0uA8
 KgvUjclSqAlwzchT4Tp4uKACz9k0DRrewyBxElE5e7APaQ3XBD/hX+4vcYU3jWa2AlaYFlayPQO
 cupa/u48byOLvVGGKPaX+SbgE3YTyvLkfrC6e+BtqMCPmjdsMzasY55Q7xYORdQ5VE/nGTVqPAX
 +mYc4nzgwGG1gr7ZjBAb76u4SyVYwqAEjC72O5ZabROxTCceKJFtG4cLEJywjS+KbW3TskQlHWr
 B9D66dEpCv/uE+PtiJRnJXbg8Gu8n6Q+WWAk19UA/YVtYEz1NPT4W8D6a+NpezZiLv+cz6h2pMZ
 /pasPus91vKykLkQ7bdS5uC6SNoOHnP5bXl0LwvCU53QAaNYnIVBIOfhNeHKDqAqj98N83WXvI5
 EB4IQd4mJIXnS0E5h8hI0xKIqQz16jz+yMzcouxJuwZJe8q42PSeR1+KEDAo5WcZNPww055LAWZ
 /97DBKLVT6Q+fDthCbFy4N5B+tTFpbIk9w5uxoS/RjTcv6JQOvyIpQ==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bc368cb0f6mr106579815e9.34.1797247509338; 
 Mon, 14 Dec 2026 03:25:09 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a496beesm263798125e9.9.2026.12.14.03.25.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:25:09 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Olivier Schonken <olivier.schonken@gmail.com>
Date: Mon, 14 Dec 2026 12:25:00 +0100
Message-ID: <20261214112504.886119-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 1/2] package/qpdf: add upstream
 security fix for GHSA-32m2-2vwh-qvhw
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LSBHSFNBLTMybTItMnZ3aC1xdmh3OgogICAgVGhlIGxpbmVhcml6YXRpb24gY2hlY2tlciBpbiBs
aWJxcGRmIGNvbnRhaW5zIGFuIHVuY29udHJvbGxlZAogICAgcmVjdXJzaW9uIGluIExpbjo6Z2V0
TGluZWFyaXphdGlvbk9mZnNldCgpCiAgICAobGlicXBkZi9RUERGX2xpbmVhcml6YXRpb24uY2Mp
LiBBIGNyYWZ0ZWQgUERGIHdpdGggYSBjeWNsaWMKICAgIGNvbXByZXNzZWQtb2JqZWN0LXN0cmVh
bSByZWZlcmVuY2UgKHhyZWYgdHlwZSAyKSBjYXVzZXMgdW5ib3VuZGVkCiAgICByZWN1cnNpb24g
YW5kIHN0YWNrIGV4aGF1c3Rpb24gaW4gZGVidWcgYnVpbGRzLCBvciBhbiBpbmZpbml0ZQogICAg
Q1BVLXNwaW5uaW5nIGxvb3AgaW4gb3B0aW1pc2VkIHJlbGVhc2UgYnVpbGRzLiBFaXRoZXIgb3V0
Y29tZSBpcyBhCiAgICBkZW5pYWwgb2Ygc2VydmljZS4KCkZvciBtb3JlIGluZm9ybWF0aW9uLCBz
ZWU6CiAgLSBodHRwczovL2dpdGh1Yi5jb20vcXBkZi9xcGRmL3NlY3VyaXR5L2Fkdmlzb3JpZXMv
R0hTQS0zMm0yLTJ2d2gtcXZodwoKVGhlIHVwc3RyZWFtIGZpeCBkb2VzIG5vdCBhcHBseSBvbiAx
MC41LjAuIFRoZSBwYXRjaCBpcyBhIGJhY2twb3J0OgppbiAxMC41LjAsIGdldExpbmVhcml6YXRp
b25PZmZzZXQoKSBpcyBkZWNsYXJlZCBpbiB0aGUgcHVibGljIGhlYWRlcgppbmNsdWRlL3FwZGYv
UVBERi5oaCwgc28gdGhlIG5ldyBwYXJhbWV0ZXIgaXMgYWRkZWQgdGhlcmUuCgpBc3Npc3RlZC1i
eTogTExNClNpZ25lZC1vZmYtYnk6IFJhcGhhw6tsIE3DqWxvdHRlIDxyYXBoYWVsLm1lbG90dGVA
bWluZC5iZT4KLS0tCiAuLi5vbi1kZXRlY3QtYS1uZXN0ZWQtY29tcHJlc3NlZC1vYmplY3QucGF0
Y2ggfCA3MCArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNzAgaW5zZXJ0aW9u
cygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHBhY2thZ2UvcXBkZi8wMDAxLUxpbmVhcml6YXRpb24t
ZGV0ZWN0LWEtbmVzdGVkLWNvbXByZXNzZWQtb2JqZWN0LnBhdGNoCgpkaWZmIC0tZ2l0IGEvcGFj
a2FnZS9xcGRmLzAwMDEtTGluZWFyaXphdGlvbi1kZXRlY3QtYS1uZXN0ZWQtY29tcHJlc3NlZC1v
YmplY3QucGF0Y2ggYi9wYWNrYWdlL3FwZGYvMDAwMS1MaW5lYXJpemF0aW9uLWRldGVjdC1hLW5l
c3RlZC1jb21wcmVzc2VkLW9iamVjdC5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAw
MDAwMDAwMDAwLi4zYTAxN2UwNDM5Ci0tLSAvZGV2L251bGwKKysrIGIvcGFja2FnZS9xcGRmLzAw
MDEtTGluZWFyaXphdGlvbi1kZXRlY3QtYS1uZXN0ZWQtY29tcHJlc3NlZC1vYmplY3QucGF0Y2gK
QEAgLTAsMCArMSw3MCBAQAorRnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogSmF5IEJlcmtlbmJpbHQgPGVq
YkBxbC5vcmc+CitEYXRlOiBTYXQsIDE1IEF1ZyAyMDI2IDE5OjA5OjQyIC0wNDAwCitTdWJqZWN0
OiBbUEFUQ0hdIExpbmVhcml6YXRpb246IGRldGVjdCBhIG5lc3RlZCBjb21wcmVzc2VkIG9iamVj
dCAoZml4ZXMKKyAjMTc1MCkKKworV2hlbiB0aGUgeHJlZiB0YWJsZSByZXBvcnRzIHRoYXQgdGhl
IG9iamVjdCBjb250YWluaW5nIGEgY29tcHJlc3NlZAorb2JqZWN0IGlzIGl0c2VsZiBhIGNvbXBy
ZXNzZWQgb2JqZWN0LCByZXBvcnQgYW4gZXJyb3IgaW5zdGVhZCBvZgorcG90ZW50aWFsbHkgZ29p
bmcgaW50byBpbmZpbml0ZSByZWN1cnNpb24uIFRoZSBjb3JyZWN0IGZpeCBpcyBqdXN0IHRvCitk
aXNhbGxvdyBuZXN0ZWQgY29tcHJlc3NlZCBvYmplY3RzLiBObyBlbGFib3JhdGUgbG9vcCBkZXRl
Y3Rpb24gaXMKK3JlcXVpcmVkLgorCitbQmFja3BvcnQ6IGdldExpbmVhcml6YXRpb25PZmZzZXQo
KSBpcyBkZWNsYXJlZCBpbiB0aGUgcHVibGljCitpbmNsdWRlL3FwZGYvUVBERi5oaCBpbiAxMC41
LjAsIHNvIGFkZCB0aGUgcmVxdWlyZV90eXBlXzEgcGFyYW1ldGVyCit0aGVyZTsgdXNlIHRoZSAx
MC41LjAgc3dpdGNoLWJhc2VkIGNvZGUuXQorCitVcHN0cmVhbTogaHR0cHM6Ly9naXRodWIuY29t
L3FwZGYvcXBkZi9jb21taXQvMzAyODRlNmNiZDllN2FlNWQ4OTNjN2UyY2RhYzM2NzQxZWRlZDcx
NQorU2lnbmVkLW9mZi1ieTogUmFwaGHDq2wgTcOpbG90dGUgPHJhcGhhZWwubWVsb3R0ZUBtaW5k
LmJlPgorLS0tCisgaW5jbHVkZS9xcGRmL1FQREYuaGggICAgICAgICAgfCAzICsrLQorIGxpYnFw
ZGYvUVBERl9saW5lYXJpemF0aW9uLmNjIHwgOSArKysrKysrLS0KKyAyIGZpbGVzIGNoYW5nZWQs
IDkgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKKworZGlmZiAtLWdpdCBhL2luY2x1ZGUv
cXBkZi9RUERGLmhoIGIvaW5jbHVkZS9xcGRmL1FQREYuaGgKK2luZGV4IDk5MjZlODdjLi41Njk4
ZTNjNiAxMDA2NDQKKy0tLSBhL2luY2x1ZGUvcXBkZi9RUERGLmhoCisrKysgYi9pbmNsdWRlL3Fw
ZGYvUVBERi5oaAorQEAgLTEzMjgsNyArMTMyOCw4IEBAIGNsYXNzIFFQREYKKyAgICAgdm9pZCBy
ZWFkSFNoYXJlZE9iamVjdChCaXRTdHJlYW0pOworICAgICB2b2lkIHJlYWRIR2VuZXJpYyhCaXRT
dHJlYW0sIEhHZW5lcmljJik7CisgICAgIHFwZGZfb2Zmc2V0X3QgbWF4RW5kKE9ialVzZXIgY29u
c3QmIG91KTsKKy0gICAgcXBkZl9vZmZzZXRfdCBnZXRMaW5lYXJpemF0aW9uT2Zmc2V0KFFQREZP
YmpHZW4gY29uc3QmKTsKKysgICAgcXBkZl9vZmZzZXRfdCBnZXRMaW5lYXJpemF0aW9uT2Zmc2V0
KFFQREZPYmpHZW4gY29uc3QmLAorKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgYm9vbCByZXF1aXJlX3R5cGVfMSA9IGZhbHNlKTsKKyAgICAgUVBERk9iamVjdEhhbmRs
ZSBnZXRVbmNvbXByZXNzZWRPYmplY3QoCisgCVFQREZPYmplY3RIYW5kbGUmLCBzdGQ6Om1hcDxp
bnQsIGludD4gY29uc3QmIG9iamVjdF9zdHJlYW1fZGF0YSk7CisgICAgIGludCBsZW5ndGhOZXh0
TihpbnQgZmlyc3Rfb2JqZWN0LCBpbnQgbiwKK2RpZmYgLS1naXQgYS9saWJxcGRmL1FQREZfbGlu
ZWFyaXphdGlvbi5jYyBiL2xpYnFwZGYvUVBERl9saW5lYXJpemF0aW9uLmNjCitpbmRleCA1NmU0
MmYyOS4uMWY1OWI2MDAgMTAwNjQ0CistLS0gYS9saWJxcGRmL1FQREZfbGluZWFyaXphdGlvbi5j
YworKysrIGIvbGlicXBkZi9RUERGX2xpbmVhcml6YXRpb24uY2MKK0BAIC03MDMsNyArNzAzLDcg
QEAgUVBERjo6bWF4RW5kKE9ialVzZXIgY29uc3QmIG91KQorIH0KKyAKKyBxcGRmX29mZnNldF90
CistUVBERjo6Z2V0TGluZWFyaXphdGlvbk9mZnNldChRUERGT2JqR2VuIGNvbnN0JiBvZykKKytR
UERGOjpnZXRMaW5lYXJpemF0aW9uT2Zmc2V0KFFQREZPYmpHZW4gY29uc3QmIG9nLCBib29sIHJl
cXVpcmVfdHlwZV8xKQorIHsKKyAgICAgUVBERlhSZWZFbnRyeSBlbnRyeSA9IHRoaXMtPm0tPnhy
ZWZfdGFibGVbb2ddOworICAgICBxcGRmX29mZnNldF90IHJlc3VsdCA9IDA7CitAQCAtNzE0LDEw
ICs3MTQsMTUgQEAgUVBERjo6Z2V0TGluZWFyaXphdGlvbk9mZnNldChRUERGT2JqR2VuIGNvbnN0
JiBvZykKKyAJYnJlYWs7CisgCisgICAgICAgY2FzZSAyOgorKwlpZiAocmVxdWlyZV90eXBlXzEp
CisrCXsKKysJICAgIHN0b3BPbkVycm9yKCJ0aGUgb2JqZWN0IHN0cmVhbSBjb250YWluaW5nIGFu
IG9iamVjdCBpcyIKKysJCQkiIGl0c2VsZiBjb250YWluZWQgaW4gYW4gb2JqZWN0IHN0cmVhbSIp
OworKwl9CisgCS8vIEZvciBjb21wcmVzc2VkIG9iamVjdHMsIHJldHVybiB0aGUgb2Zmc2V0IG9m
IHRoZSBvYmplY3QKKyAJLy8gc3RyZWFtIHRoYXQgY29udGFpbnMgdGhlbS4KKyAJcmVzdWx0ID0g
Z2V0TGluZWFyaXphdGlvbk9mZnNldCgKKy0gICAgICAgICAgICBRUERGT2JqR2VuKGVudHJ5Lmdl
dE9ialN0cmVhbU51bWJlcigpLCAwKSk7CisrICAgICAgICAgICAgUVBERk9iakdlbihlbnRyeS5n
ZXRPYmpTdHJlYW1OdW1iZXIoKSwgMCksIHRydWUpOworIAlicmVhazsKKyAKKyAgICAgICBkZWZh
dWx0OgorLS0gCisyLjU0LjAKKwotLSAKMi41NC4wCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBi
dWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2J1aWxkcm9vdAo=
