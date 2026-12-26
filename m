Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F6A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JCWM6kLA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4ZxjANE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11B6160686;
	Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ccgPEUf20yu; Sat, 26 Dec 2026 16:39:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1D5E260643
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303160;
	b=hUMGYhNQoAO1JnOtPvyMdA9E/IozPuHgQlul+Pd/DnG3Gnj2kKCP2VE1lpgX+ifBSeY/
	 7JPN0ppJujrZyAudpjjAOHH8Lc9vNPV3McsXi9empD9Vf82B0uO0qPTp+DSMKmuu38Btv
	 bXfy1lTQWhI6e+sbJ9fgebwr/QDQOqKGXTZf98sMpDjD+vZ4KnM+ewP3VhqWEi8+JDZIp
	 H1qc6m1ir80Q8/c+sQP5Hn3XW6nP36b91yd0dEGlmQff9njeLVrEBBGM9pxpSMUFBL2Yv
	 bbdYhKeTSvzLK93d/apjBk9XFAmcaaPsLioKiaz/W1QHGRF+s6bizPO5DE3sGsMdKxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=//jNIKu1GIr9IwT9AF+aI9a8aTM2Msmab687UHhWb5Q=;
	b=q6YYpk65Hd0BR48/eRbX1pRw1WIlAYFrTjA8f+4Jp45ZkCSLLpdzBsKWiDdiM2avZVTO
	 hZvN/+Uzm1QWpRFUSroOTiDda1prtrYcU0XUh7/g7XQVF3FRP0KuOPdzn4jjODuRfklZz
	 qsMIVpAqGDsFIdqwPh+1ie4iY/YFJvazOYJlmiOG3xVKQ4QbLY/PNBm9kUILykbtRu37o
	 oiRRQhjUuwJFIW5MhF3EAmBy4kz+wUVxh9P6iX4DM2VVl+NS443HpbcRJc9252MkKMwB/
	 oAh98REpgUf4TvSz5BqgqrlEmIqbEbKuggKpnwuc+6eAt5jtQcIM5DRkRB9U9iYrovw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4ZxjANE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303160;
	bh=//jNIKu1GIr9IwT9AF+aI9a8aTM2Msmab687UHhWb5Q=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=JCWM6kLAbG7NuIROGEjXkjR2M9n6UQL2v7vbnW+9y2gI4jGvc5Pye8ttrcQ7DOo+7
	 D7Ch6j4V2wUar6vFf76WZ5dsxo9lAzHYuAkwzxQttu4LVQ0Bwm1MpwYHwMg3M/dpzJ
	 u5Op77C7FXuAKfhCUmAXRfFBC4k7etDCGe3HjF0ofYLqX5Mozk+CRkWoMUw4hWdM0R
	 9JjH9GBR0WVr8uopMesv6ERwSR9LeO2qq3kOz9+xSKtWKPEViL1H40HTk5n4xU9G4x
	 muPR2o34FpwN3UqpTRAfDDGFoxuy/MnsphUMg6f7KHHVyCgJdf51IYCX9dJIFqoicf
	 J1Fdiy6iFB2XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D5E260643;
	Sat, 26 Dec 2026 16:39:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 76CC449D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 656BD60699
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D2eCHBV0mBw0 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 294FF60686
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=d4ZxjANE
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 294FF60686
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:16 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso28973575e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303154; x=1798907954; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=71KGh0ThbJIv0qdTKuRYKn/PVdE5ZzfoXrP+aU34MT0=;
 b=d4ZxjANEsDGNWJEx1ejMWDvVkJvZXElmnrBSFPP2duwAjV1nxoMYAPOdfbFjugaelF
 4+m/SoBCpwV8ZO9VYImq/jc0OFa22SEXQFSpwNDjVJktYpgtrwoaQWlzzpFqJrUHcWXX
 vrTULj+mKCTz/KetX76occq1OF8v0dXsSKMr5TEXCHkDz9IhljHeglsRB+kp6iX42MFZ
 XRe+5AH7spm6hXX3Qr2NkS3hrVR+rHSLIIf9Ju7mP9Yxdh8uMd42ESbEbsosAdfTGohu
 CnzmXehAgo4EmH0Qir9pClSXAqeZGDalhyYOqFVB3x2YnxfylWKo+liongiZaYNO1mkG
 ihPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303154; x=1798907954;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=71KGh0ThbJIv0qdTKuRYKn/PVdE5ZzfoXrP+aU34MT0=;
 b=q6ArPev8jTXQb16XBfHRUiWnK5q9Pwk7OitIyUusKC/M8k4VW62sjOxmqAVjyWybbl
 40DG1NUhNvUUssg6NWfsXo0oUtSukwidwedAQpXIwrlp+htwZSj5Y8sHc0tyKX6fkPLG
 fB5siTXGxZSUBAGRK2yDYvGJVSdyrx/2MD5ti5DD/+79r6j6ad6/akX6867/69AH+QTl
 Dxt90BW84SOV4CBFdHHnReRLg9Tb1xsSEXrM1zhafoTxS1PsT23JVsYKdMlRoXT36LtP
 kGyMAjtPneaD+AtJeX9566TME0nLNiFYvANrkscLA5YUcsiLMRNU5A6r1BFDEv2Ue83A
 B8Hg==
X-Gm-Message-State: AB4q+uFGLTcN4rRC4AZzqXZ/HsNP72LG9I2LoU/X3sJI/EMwnGFoL2Br
 BP5MVtwpJbteSQKNm7HJyhBGEEKNa/X78SVCnLoV7YjZaQxLHzu++/AsKFO7Gq09
X-Gm-Gg: AZFdTZcrK63GT8vkDZHNZ3Snzu7SFGWryh3g76RO2c8TR0S2GymR6AhTkK/ZKGZrLuw
 Jxu5CEvx+Anfn1ucl4hLBCYdf8nFv0JBSVQ3PONv+THLYJc1V7HfIyG2BtSpHUTNHexIPvzjHMM
 584usKz4vsCAFMNiDOlduKFAP9AoRH5brplQjDl4lwbxxwEArXUWdL1rL5wJadavec1d4xSDubW
 pXYfmNayGqk6g95UyLeOMvuu2Cjz/wDaz+/aYqbfjiN/UW3ARZ/DKlA82nXYhor9TfxSMHOihvB
 tXqLqunsttA9H5yRRSxZCTLuikVBSZ2mm+yW7s50ht46bZ8jijgvWqorplXlK9E8qAv6uA//Cej
 y2/LEnK5QKlx5e5KqBldmFiDQDb8K/RlsJ4ZtzPyQAQv+4j9970N4Nw9N2ULJUdH3ZaOWtTNfPR
 2BccSw80Xl/RXIvT90gep58tGiIptqIgnAwv6ImRt9+JTE32JThspTj423NJeJYjjUzopybfLyf
 CoqpqWuUQJmy8I7HrNAAIBwNpeU2B3oKGy6Tz556LCL3UT+yWhogg0vv/2Nle68KacaE7j0wD31
 ORDtYwv9SmtFSHPXhr6yEK2hzs3mKWq6Yx8v3JlNoCMDCsJxYNNIrlj5So75cLeBbgeJKCfYqQ=
 =
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id
 5b1f17b1804b1-4bdd2beca89mr205466375e9.0.1798303154338; 
 Sat, 26 Dec 2026 08:39:14 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:36 +0100
Message-ID: <20261226163840.397707-16-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 15/19] configs/sipeed_licheepi_4a: fix OpenSBI
 with gcc 15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGRlZmNvbmZpZyB1c2VzIGdjYyAxNSwgd2hlcmUgQzIzIGlzIHRoZSBkZWZhdWx0LiBUaGUg
dmVuZG9yIE9wZW5TQkkKZGVmaW5lcyBpdHMgb3duIGJvb2wgdHlwZSwgd2hpY2ggaXMgYW4gZXJy
b3Igd2l0aCBDMjMuCgpCYWNrcG9ydCB0aGUgdXBzdHJlYW0gcGF0Y2ggdGhhdCBzZXRzIHRoZSBD
IHN0YW5kYXJkIHRvIGdudTExLgoKRml4ZXM6CgogIGluY2x1ZGUvc2JpL3NiaV90eXBlcy5oOjQ3
OjMzOiBlcnJvcjog4oCYYm9vbOKAmSBjYW5ub3QgYmUgZGVmaW5lZCB2aWEg4oCYdHlwZWRlZuKA
mQoKU2lnbmVkLW9mZi1ieTogQW5nZWxvIENvbXBhZ251Y2NpIDxhbmdlbG8uY29tcGFnbnVjY2lA
Z21haWwuY29tPgotLS0KTm90IHJ1biBvbiB0aGUgcmVhbCBib2FyZCwgYSB0ZXN0IGlzIHdlbGNv
bWUuCgogLi4uLWRlZmluZS1DLWxhbmd1YWdlLXN0YW5kYXJkLXRvLWdudTExLnBhdGNoIHwgMzYg
KysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDM2IGluc2VydGlvbnMoKykKIGNy
ZWF0ZSBtb2RlIDEwMDY0NCBib2FyZC9zaXBlZWQvbGljaGVlcGlfNGEvcGF0Y2hlcy9vcGVuc2Jp
LzAwMDEtTWFrZWZpbGUtZGVmaW5lLUMtbGFuZ3VhZ2Utc3RhbmRhcmQtdG8tZ251MTEucGF0Y2gK
CmRpZmYgLS1naXQgYS9ib2FyZC9zaXBlZWQvbGljaGVlcGlfNGEvcGF0Y2hlcy9vcGVuc2JpLzAw
MDEtTWFrZWZpbGUtZGVmaW5lLUMtbGFuZ3VhZ2Utc3RhbmRhcmQtdG8tZ251MTEucGF0Y2ggYi9i
b2FyZC9zaXBlZWQvbGljaGVlcGlfNGEvcGF0Y2hlcy9vcGVuc2JpLzAwMDEtTWFrZWZpbGUtZGVm
aW5lLUMtbGFuZ3VhZ2Utc3RhbmRhcmQtdG8tZ251MTEucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwMC4uNjAyOWM4NjEyMQotLS0gL2Rldi9udWxsCisrKyBiL2JvYXJk
L3NpcGVlZC9saWNoZWVwaV80YS9wYXRjaGVzL29wZW5zYmkvMDAwMS1NYWtlZmlsZS1kZWZpbmUt
Qy1sYW5ndWFnZS1zdGFuZGFyZC10by1nbnUxMS5wYXRjaApAQCAtMCwwICsxLDM2IEBACitGcm9t
IDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAgTW9uIFNlcCAxNyAwMDow
MDowMCAyMDAxCitGcm9tOiBWbGFkaW1pciBLb25kcmF0aWV2IDx2bGFkaW1pci5rb25kcmF0aWV2
QG1vYmlsZXllLmNvbT4KK0RhdGU6IFRodSwgMTMgTm92IDIwMjUgMTA6MTY6NDggKzAyMDAKK1N1
YmplY3Q6IFtQQVRDSF0gTWFrZWZpbGU6IGRlZmluZSBDIGxhbmd1YWdlIHN0YW5kYXJkIHRvICJn
bnUxMSIKKworQyBsYW5ndWFnZSBzdGFuZGFyZCB3YXMgbm90IHNwZWNpZmllZCwgaW1wbHlpbmcg
ZGVmYXVsdCB0aGF0IGlzCitkZXBlbmRpbmcgb24gdGhlIGNvbXBpbGVyIHZlcnNpb24uIEZvcmNl
ICJnbnUxMSIsIHNhbWUgYXMgZm9yIHRoZQorTGludXgga2VybmVsCisKK1NpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIEtvbmRyYXRpZXYgPHZsYWRpbWlyLmtvbmRyYXRpZXZAbW9iaWxleWUuY29tPgor
UmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CitMaW5rOiBodHRw
czovL2xvcmUua2VybmVsLm9yZy9yLzIwMjUxMTEzMDgxNjQ4LjI3MDg5OTAtMS12bGFkaW1pci5r
b25kcmF0aWV2QG1vYmlsZXllLmNvbQorU2lnbmVkLW9mZi1ieTogQW51cCBQYXRlbCA8YW51cEBi
cmFpbmZhdWx0Lm9yZz4KKworVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNvbS9yaXNjdi1zb2Z0
d2FyZS1zcmMvb3BlbnNiaS9jb21taXQvODI1ZDBlOTE4YTllNDFjYzU3MDk3YThjYjkxM2YyNjU1
MDY5OTkxMQorW0FuZ2VsbzogcmViYXNlIG9uIHRoZSB2ZW5kb3IgdmVyc2lvbl0KK1NpZ25lZC1v
ZmYtYnk6IEFuZ2VsbyBDb21wYWdudWNjaSA8YW5nZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4K
Ky0tLQorIE1ha2VmaWxlIHwgMSArCisgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCisK
K2RpZmYgLS1naXQgYS9NYWtlZmlsZSBiL01ha2VmaWxlCitpbmRleCA5YWQ1OTliLi5lZDE0MzQz
IDEwMDY0NAorLS0tIGEvTWFrZWZpbGUKKysrKyBiL01ha2VmaWxlCitAQCAtMjEyLDYgKzIxMiw3
IEBAIEdFTkZMQUdTCSs9CSQoZmlybXdhcmUtZ2VuZmxhZ3MteSkKKyAKKyBDRkxBR1MJCT0JLWcg
LVdhbGwgLVdlcnJvciAtZmZyZWVzdGFuZGluZyAtbm9zdGRsaWIgLWZuby1zdGFjay1wcm90ZWN0
b3IgLWZuby1zdHJpY3QtYWxpYXNpbmcgLU8yCisgQ0ZMQUdTCQkrPQktZm5vLW9taXQtZnJhbWUt
cG9pbnRlciAtZm5vLW9wdGltaXplLXNpYmxpbmctY2FsbHMKKytDRkxBR1MJCSs9CS1zdGQ9Z251
MTEKKyBDRkxBR1MJCSs9CS1tbm8tc2F2ZS1yZXN0b3JlIC1tc3RyaWN0LWFsaWduCisgQ0ZMQUdT
CQkrPQktbWFiaT0kKFBMQVRGT1JNX1JJU0NWX0FCSSkgLW1hcmNoPSQoUExBVEZPUk1fUklTQ1Zf
SVNBKQorIENGTEFHUwkJKz0JLW1jbW9kZWw9JChQTEFURk9STV9SSVNDVl9DT0RFX01PREVMKQor
LS0gCisyLjUzLjAKKwotLSAKMi41My4wCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJv
b3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxk
cm9vdAo=
