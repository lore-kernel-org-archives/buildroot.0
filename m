Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A21606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 14:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sqxUdHMt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F47B80C64;
	Mon, 14 Dec 2026 14:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZNfqhvl3-kQs; Mon, 14 Dec 2026 14:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5125580D0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797257873;
	b=WDEkP9Gsf4/0AAn1brB+2MHRAg7G4EKwlrdoAIIFbclpw50CouHqfrvMAlulGyGY8Y8u
	 UGRl8lfp1fj+ji6yESstHAhrkYlfeF3/27dfjQetJZfjEbfUzTeUpdiQ5oXBuJE8K9/2E
	 xMMBC+pgy6eNrjJi+jlvmrDLMpc/nTHri3EM/cJ5s/Q5zu62A7YJrFdUrG18NCVrXREA2
	 aykbGr3wtLSIb//yjYPT9wJUex7hgpbUKYcpCFRKdeyUe2XUDPqX8eqYluQyHF5pq7anp
	 CaAjtrjldoVXqGWdLuqSXuIOYIKXJF6nxnOT5FrjGRdMOBUVWBYyylbCo989inidc3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797257873;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=f0gBzagmn4uSgqFXFyN1XOCsjGtujKl+fbJJrIjVTWE=;
	b=Lof+DeKSpYCpI9ci7eOF7hFqtNZTtDCx62ys6tn5m56LED4LRtTiV9FSYv2ZdLYcX9An
	 NaJ4NhexLr6He41Oe3V8kALggWuabDm90c5SNYL2D/h7u79PdKXYCI6PaGIkmhWk5dsEJ
	 xx9Hu/vhUgkWbpYAxTo6PQXBj6fTNHunayjR2WNaFuN+wtCwZf/ABQlf+80L+kK4e0z9b
	 oeJQwR3dDWgmDsb9olkBQyanAdhC9bWE5TdpSLt8WNctB9XsiL+abAc1oKxOZLVYU8fZO
	 4pnc1+Tz0Ph2uDDT9LONxbY2an0E54lqBUG6VLEBngLWrB5fvER0clsuOVang0GukQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797257873;
	bh=f0gBzagmn4uSgqFXFyN1XOCsjGtujKl+fbJJrIjVTWE=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=sqxUdHMtD9J/3mVZiTjalrF6yZWOy6s5HgV1NfGhOeDlPGko0WhYz8KP+MV1OlNU/
	 Tk5dWYbbphQVE0mHe5ddXG3OOZqfq6soIMlOJxoybMNB6P7VbqAKGnIUZ6lx0rmE5k
	 hAY2+sO2GnWO8t9HFHSBMY+WHmeQ4WKImD7R4/+Gdua6gh02/U0s3YsQIV5VVlZtHc
	 2dN4glrOLKJFEP6FHaWAQIoJstPI05hgdh5SlUEvuzj5+shp1BGTEey5InUR1SEnKE
	 OIMXoUrCs0visghpos5QpM6VGjUw/aj7kUNpSn8vD47DPfiWhFAP1CHOPlr1f5HQIF
	 Gy2jgwpLcxJJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5125580D0F;
	Mon, 14 Dec 2026 14:17:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FA141BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 14:17:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 21D4860724
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 14:17:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pOy29X7QMtOh for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 14:17:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA6F6605ED
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA6F6605ED
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 14:17:48 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so28082455e9.3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 06:17:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797257866; x=1797862666;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=y0UjJjwB9AGaTNhIiI3NFHdjIHOoHNqHIXSgjBkVeH4=;
 b=zHgAanWsm+Kv7gj9qBipUAftRbRAT+krxxcGrMoPsIs7Qs5UuOVyzcWgaoglPSymMX
 ypioFk9f6/wZn89GjMnFXZyFfDZmZOXf5Ec+qAkmXPrlDrNlNjEqgwaTwIYC6iIbDbzJ
 dULrBesTbZHb0qQXWXtLDrLlSKc/MvQMnANl2vv35BmpJtJH0dc7/5d+nG884Nmr76GG
 F6sGsXEdnreIuic4sNabTCsL7cTu0ll0L5iJurt9f7GWSRrdS2Xl73n/+fH4vevllW3L
 zkH/fRbvrobwnnNcrO03K06+UE86MD5kftZsnpu2cDFDlSfafVY+RqxdZ1zRfiIpWW20
 4GRA==
X-Gm-Message-State: APuU4Z8HlUJjGR+ZjXDPcKnYcmMmNad6E2xHUlSRm5iaTfwhgLjYJfY2
 VJPY1aJFMkV9p5lv3nU+GdpOJLhkltHT8JjqtdwaGg1d5MVtVkj7jyDPBGYuy1H89h3dP/OUHBn
 JmrkWmCLnZ1Qf
X-Gm-Gg: AZFdTZfG1WKEt4zybVAA+Vpwcyb2IGD3/ULaXiduSclbrw8wuEutPLQ+/q0ukjIO7vA
 i7EQ92E7GQs74ie0vhVFGl0fM2gt65sQ7y0oqvNxJ4Z/dO3pqbDRe1KaY3mSeHqjSFwGcxqmHOo
 HwoQTJtThaEiUJkeOicMtnj05qVeBjtveeGq2m8AtbrynjaP90d7HPKBMcEFMKBC0fC2q6I39E+
 o15/FZQaOcen/h05fAQ64IWmxjfpjm/Ok9KsRlrTJ+mb0PqOeKhPtTWO0I0GTVMcy2vLNNjFx/E
 aO5ukIiwndijrnPE3VfVhFlIYTlvo25BfafXEtuPq/Rg+mgOGjarDYwG7zXXTrLJeGiuzxYD0RZ
 d+JFjghWkycdke5lse+ID2mPyeG+rxHSsnbuUOb1HU53FuhpPGlfZZar6uBHGxuOVRH43uEAwnz
 3cMHkGStQbrtntIgTghCZbdYDMJCW4H5zbH9VPH8ZUVEFsFpRuX8nhwz5odgpyLR5ODOQxezm4I
 MO6znERpnuBgWgxpOubXJrGBMD4xPRwNRAUMKhc656CQRgKHbinVjViGJAI1IHqJn6Lpmc7PSMP
 if9ozfhGT6W+GPwWglIqrBBCsxBW2qVoGibpaGAPAt6LnRA8dr41
X-Received: by 2002:a05:600c:b8d:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bc3678689cmr126320095e9.0.1797257866129; 
 Mon, 14 Dec 2026 06:17:46 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8973ceb7sm1863825e9.8.2026.12.14.06.17.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:17:45 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 15:17:38 +0100
Message-ID: <20261214141740.959709-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2026.11.x] package/python3: security bump
 version to 3.14.11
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
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, titouan.christophe@mind.be,
 thomas.perale@mind.be
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aHR0cHM6Ly93d3cucHl0aG9uLm9yZy9kb3dubG9hZHMvcmVsZWFzZS9weXRob24tMzE0MTEvCmh0
dHBzOi8vZG9jcy5weXRob24ub3JnL3JlbGVhc2UvMy4xNC4xMS93aGF0c25ldy9jaGFuZ2Vsb2cu
aHRtbAoKTWFzdGVyIGlzIG9uIHRoZSAzLjE1Lnggc2VyaWVzIChjb21taXQgOGNmNjYzYzM0YiAi
cGFja2FnZS9weXRob24zOgpzZWN1cml0eSBidW1wIHZlcnNpb24gdG8gMy4xNS4zIiksIHNvIGJ1
bXAgdG8gdGhlIDMuMTQueCBzZWN1cml0eQpyZWxlYXNlIG9mIHRoZSBzYW1lIGRheSBpbnN0ZWFk
LgoKQnVpbGQgdGVzdGVkIHdpdGggdXRpbHMvdGVzdC1wa2cgb24gdGhlIGRlZmF1bHQgdG9vbGNo
YWluIHNldCAocHl0aG9uMwp3aXRoIGJ6aXAyLCBjdXJzZXMsIHB5ZXhwYXQsIHJlYWRsaW5lLCBz
cWxpdGUsIHNzbCwgeHogYW5kIHpsaWIKZW5hYmxlZCk6IDQgYnVpbGRzIE9LLCAyIHNraXBwZWQg
KGJvb3RsaW4tYXJtdjdtLXVjbGliYywgbm8gTU1VLCBhbmQKYnItYXJtLWZ1bGwtc3RhdGljLCBz
dGF0aWMgbGlicmFyaWVzIG9ubHkpLgoKUnVudGltZSB0ZXN0ZWQgd2l0aCB0ZXN0cy5wYWNrYWdl
LnRlc3RfcHl0aG9uLlRlc3RQeXRob24zUHljIGFuZApUZXN0UHl0aG9uM1B5LgoKRml4ZXMgdGhl
IGZvbGxvd2luZyBzZWN1cml0eSBwcm9ibGVtczoKCmdoLTE2MjU3NzogVXBkYXRlIHpzdGQgdG8g
djEuNi4wIGluIEFuZHJvaWQsIGlPUywgYW5kIFdpbmRvd3MgYnVpbGRzIHRvCiAgYWRkcmVzcyBD
VkUgMjAyNi0xMjQ4NTEuCmdoLTE2MjQ5MzogVXBkYXRlIGJ1bmRsZWQgbGliZXhwYXQgdG8gdmVy
c2lvbiAyLjExLjAgZm9yIHRoZSBmaXhlcyB0bwogIENWRSAyMDI2LTEyNDMxNywgQ1ZFIDIwMjYt
MTI4MjQxLCBhbmQgQ1ZFIDIwMjYtMTM0NzAzLgpDVkUgMjAyNi0xNjA1MiwgZ2gtMTYxNzA3OiBo
dHRwLmNvb2tpZXMgbm93IHJhaXNlcyBDb29raWVFcnJvciBvbiBhbnkKICBhdHRlbXB0IHRvIHNl
dCBhIHZhbHVlIHN0cmluZyB0aGF0IGNvbnRhaW5zIHRoZSByZXNlcnZlZCBzZXBhcmF0b3IKICBj
aGFyYWN0ZXIgOyB0byBhbnkgYXR0cmlidXRlIGV4Y2VwdCBjb21tZW50LgpDVkUgMjAyNi0xMTU3
OTEsIGdoLTE2MTcwNTogUmVtb3ZlIHN5cy5wYXRoWzBdIGluIGd6aXAsIHRhcmZpbGUgYW5kCiAg
emlwZmlsZSBjb21tYW5kIGxpbmUgaW50ZXJmYWNlIHRvIHByZXZlbnQgc2hhZG93aW5nIHN0YW5k
YXJkIGxpYnJhcnkKICBtb2R1bGVzIGZyb20gZXh0cmFjdGVkIGZpbGVzLiBJc3N1ZSByZXBvcnRl
ZCBieSBKZWxsZSBaaWpsc3RyYSwgcGF0Y2gKICBieSBHcmVnb3J5IFAuIFNtaXRoIGFuZCBWaWN0
b3IgU3Rpbm5lci4KQ1ZFIDIwMjYtMTI0MjQ5LCBnaC0xNjE1Njk6IEZpeCBodHRwLmNvb2tpZWph
ci5Db29raWVKYXIgZGVsZXRpbmcgYQogIHN0b3JlZCBjb29raWUgd2hlbiBhIHJlc3BvbnNlIGZy
b20gYW4gdW5yZWxhdGVkIGhvc3Qgc2V0cyBhbiBhbHJlYWR5CiAgZXhwaXJlZCBjb29raWUgd2l0
aCBhIERvbWFpbiBvciBQYXRoIGF0dHJpYnV0ZSBwb2ludGluZyBhdCB0aGF0CiAgY29va2llLiBU
aGUgY29va2llIHBvbGljeSBpcyBub3cgY29uc3VsdGVkIGJlZm9yZSBhbiBleHBpcmVkIGNvb2tp
ZSBpcwogIGFsbG93ZWQgdG8gZGVsZXRlIGFuIGV4aXN0aW5nIG9uZS4KZ2gtMTYxMTkyOiBVcGRh
dGUgYnVuZGxlZCBsaWJleHBhdCB0byB2ZXJzaW9uIDIuMTAuMCBmb3IgdGhlIGZpeGVzIHRvCiAg
Q1ZFIDIwMjYtMTEzMzUxLCBDVkUgMjAyNi0xMTU1MDYsIENWRSAyMDI2LTExNzYxMCBhbmQgQ1ZF
IDIwMjYtMTE4MzcwLgpDVkUgMjAyNi0xMTkxNzAsIGdoLTE2MDkyMzogRml4IGZldGNoaW5nIHdp
dGggLWZpcHMgcHJvcGVydHkgZm9yCiAgdXNlZGZvcnNlY3VyaXR5PVRydWUgaW4gaGFzaGxpYi4g
VGhpcyBpc3N1ZSBvbmx5IGFmZmVjdHMgUHl0aG9uCiAgMy4xNC4xMCwgYW5kIGFsbCBvdGhlciBQ
eXRob24gdmVyc2lvbnMgYXJlIHVuYWZmZWN0ZWQuCkNWRSAyMDI2LTExNjU2NiwgZ2gtMTYwODk4
OiBzb2NrZXQuZ2V0YWRkcmluZm8oKSBub3cgcmVqZWN0cyBudWxsIGJ5dGVzCiAgd2l0aGluIGhv
c3QgYW5kIHBvcnQgcGFyYW1ldGVycyBhcyB0aGlzIHByZXZpb3VzbHkgY2F1c2VkIHRoZSB2YWx1
ZXMKICB0byBiZSBzaWxlbnRseSB0cnVuY2F0ZWQuCkNWRSAyMDI2LTExNTU1OSwgZ2gtMTYwMzY5
OiBpbWFwbGliLklNQVA0LnN0YXJ0dGxzKCkgbm93IHJlamVjdHMKICB1bmV4cGVjdGVkIHBsYWlu
dGV4dCBidWZmZXJlZCBhZnRlciB0aGUgU1RBUlRUTFMgcmVzcG9uc2UsIHByZXZlbnRpbmcKICBp
dCBmcm9tIGJlaW5nIHByb2Nlc3NlZCBhcyBUTFMtcHJvdGVjdGVkIGRhdGEuCmdoLTE2MDQ5OTog
Rml4IHVuYm91bmRlZCBtZW1vcnkgZ3Jvd3RoIGluIGFzeW5jaW8gVExTIGNvbm5lY3Rpb25zIHdo
ZW4gYQogIHBlZXIgc3RvcHMgcmVhZGluZyBidXQga2VlcHMgc2VuZGluZyByZWNvcmRzIHRoYXQg
bWFrZSBPcGVuU1NMCiAgZ2VuZXJhdGUgaXRzIG93biByZXBsaWVzIChzdWNoIGFzIFRMUyAxLjIg
cmVuZWdvdGlhdGlvbiBhbGVydHMpLgogIFJlYWRpbmcgZnJvbSB0aGUgcGVlciBpcyBub3cgcGF1
c2VkIHdoZW4gdGhpcyBvdXRwdXQgYWNjdW11bGF0ZXMsCiAgaW5zdGVhZCBvZiBvbmx5IHdoZW4g
YXBwbGljYXRpb24gZGF0YSBkb2VzLgpnaC0xNjA1MDY6IEZpeCBvcy5wYXRoLnJlYWxwYXRoKCkg
b24gV2luZG93cyByZXR1cm5pbmcgdGhlIHdyb25nIHBhdGgKICBmb3IgYSBicm9rZW4gcmVsYXRp
dmUgc3ltYm9saWMgbGluayByZWFjaGVkIHRocm91Z2ggYSBzeW1ib2xpYyBsaW5rIHRvCiAgYSBk
aXJlY3RvcnkuIFRoaXMgYWxsb3dlZCB0YXJmaWxlIGV4dHJhY3Rpb24gd2l0aCB0aGUgJ2RhdGEn
IG9yICd0YXInCiAgZmlsdGVyIHRvIGNyZWF0ZSBhIGZpbGUgb3V0c2lkZSB0aGUgZGVzdGluYXRp
b24gZGlyZWN0b3J5LgpnaC0xNjEzMjM6IE9uIFdpbmRvd3MsIHRoZSAndGFyJyBhbmQgJ2RhdGEn
IHRhcmZpbGUgZXh0cmFjdGlvbiBmaWx0ZXJzCiAgbm93IHJlZnVzZSBtZW1iZXIgbmFtZXMgYW5k
IGxpbmsgdGFyZ2V0cyB0aGF0IGhhdmUgYSBkcml2ZSBidXQgYXJlIG5vdAogIGFic29sdXRlLCBz
dWNoIGFzIEM6Zm9vLCB3aXRoIEFic29sdXRlUGF0aEVycm9yIG9yIEFic29sdXRlTGlua0Vycm9y
LgogIFN1Y2ggbWVtYmVycyBjb3VsZCBiZSBleHRyYWN0ZWQgb3V0c2lkZSB0aGUgZGVzdGluYXRp
b24gZGlyZWN0b3J5LgogIEZpeGVzIENWRSAyMDI2LTEwNzc4NC4KZ2gtMTYwNDIwOiBGaXggem9u
ZWluZm8uWm9uZUluZm8gb24gV2luZG93cyBhY2NlcHRpbmcga2V5cyBpbiB3aGljaCBhCiAgY29t
cG9uZW50IGFmdGVyIGEgLyBzdGFydHMgd2l0aCBhIGRyaXZlIGxldHRlciwgc3VjaCBhcwogIEFt
ZXJpY2EvQzpcZmlsZS4gU3VjaCBhIGtleSBjb3VsZCBvcGVuIGEgZmlsZSBvdXRzaWRlIHRoZSB0
emRhdGEKICBwYWNrYWdlOyBpdCBub3cgcmFpc2VzIFZhbHVlRXJyb3IuCmdoLTE1ODkwNzogUHJv
eHlCYXNpY0F1dGhIYW5kbGVyIGFuZCBQcm94eURpZ2VzdEF1dGhIYW5kbGVyIG5vIGxvbmdlcgog
IHNlbmQgY3JlZGVudGlhbHMgaW4gcmVzcG9uc2UgdG8gNDA3IGZyb20gYSBkaXJlY3Qgb3JpZ2lu
LiBBCiAgc2NoZW1lLWxlc3MgbG9va3VwIGFnYWluc3QgdGhlIG9yaWdpbiBob3N0IGNvdWxkIG1h
dGNoIHBhc3N3b3JkcwogIHN0b3JlZCBmb3IgYW4gSFRUUFMgVVJMIGFuZCByZXRyeSB0aGUgY2xl
YXJ0ZXh0IHJlcXVlc3Qgd2l0aAogIFByb3h5LUF1dGhvcml6YXRpb24uCmdoLTE1ODkyODogRml4
IGEgYnVmZmVyIG92ZXJmbG93IHdoZW4gaW5pdGlhbGl6aW5nIGEgYnl0ZWFycmF5IGZyb20gYW4K
ICBpdGVyYXRvci4KCkFzc2lzdGVkLWJ5OiBMTE0KU2lnbmVkLW9mZi1ieTogUmFwaGHDq2wgTcOp
bG90dGUgPHJhcGhhZWwubWVsb3R0ZUBtaW5kLmJlPgotLS0KIHBhY2thZ2UvcHl0aG9uMy9weXRo
b24zLmhhc2ggfCA0ICsrLS0KIHBhY2thZ2UvcHl0aG9uMy9weXRob24zLm1rICAgfCAyICstCiAy
IGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9wYWNrYWdlL3B5dGhvbjMvcHl0aG9uMy5oYXNoIGIvcGFja2FnZS9weXRob24zL3B5dGhv
bjMuaGFzaAppbmRleCA3MjcyNTU1MjU4Li5kNDM4ZGUwZDg1IDEwMDY0NAotLS0gYS9wYWNrYWdl
L3B5dGhvbjMvcHl0aG9uMy5oYXNoCisrKyBiL3BhY2thZ2UvcHl0aG9uMy9weXRob24zLmhhc2gK
QEAgLTEsNCArMSw0IEBACi0jIEZyb20gaHR0cHM6Ly93d3cucHl0aG9uLm9yZy9kb3dubG9hZHMv
cmVsZWFzZS9weXRob24tMzE0MTAvCi1zaGEyNTYgIGRlNDE0YTU3MTE5YWJlZjUyNzg0ZDg5OTNl
MzQxZDUzYWVkNjM1ZmMyYjA1YzI2MDdkOWY5OGEyYzViNzIwMzIgIFB5dGhvbi0zLjE0LjEwLnRh
ci54egorIyBGcm9tIGh0dHBzOi8vd3d3LnB5dGhvbi5vcmcvZG93bmxvYWRzL3JlbGVhc2UvcHl0
aG9uLTMxNDExLworc2hhMjU2ICA3MDBiNjU0NGMzOWRhYjU4ZGNkZTJkOTM1OGU3N2EzNDA4OTk1
YWExYmY5ZmE2ZWI1MTEwNTQzMmZlNGU2MzM1ICBQeXRob24tMy4xNC4xMS50YXIueHoKICMgTG9j
YWxseSBjb21wdXRlZAogc2hhMjU2ICBiMGUyNWE3OGNmZmI0M2Y0ZDkyZGU4YjYxY2NmYTFmMWY5
OGVjYmMyMjMzMGI1NGI1MjUxZTdiNmJhMDEwMjMxICBMSUNFTlNFCmRpZmYgLS1naXQgYS9wYWNr
YWdlL3B5dGhvbjMvcHl0aG9uMy5tayBiL3BhY2thZ2UvcHl0aG9uMy9weXRob24zLm1rCmluZGV4
IGMyNDAyMGFmOWIuLjFjNzk4NGNmNTMgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvcHl0aG9uMy9weXRo
b24zLm1rCisrKyBiL3BhY2thZ2UvcHl0aG9uMy9weXRob24zLm1rCkBAIC01LDcgKzUsNyBAQAog
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMKIAogUFlUSE9OM19WRVJTSU9OX01BSk9SID0gMy4xNAot
UFlUSE9OM19WRVJTSU9OID0gJChQWVRIT04zX1ZFUlNJT05fTUFKT1IpLjEwCitQWVRIT04zX1ZF
UlNJT04gPSAkKFBZVEhPTjNfVkVSU0lPTl9NQUpPUikuMTEKIFBZVEhPTjNfU09VUkNFID0gUHl0
aG9uLSQoUFlUSE9OM19WRVJTSU9OKS50YXIueHoKIFBZVEhPTjNfU0lURSA9IGh0dHBzOi8vcHl0
aG9uLm9yZy9mdHAvcHl0aG9uLyQoUFlUSE9OM19WRVJTSU9OKQogUFlUSE9OM19MSUNFTlNFID0g
UHl0aG9uLTIuMCwgb3RoZXJzCi0tIAoyLjU0LjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1
aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8v
YnVpbGRyb290Cg==
