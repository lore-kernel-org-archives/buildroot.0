Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8D7606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 17:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rbfEpxmq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0BK7iLC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9552D80994;
	Mon, 28 Dec 2026 17:52:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oeuBcBeOTblP; Mon, 28 Dec 2026 17:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9B8C8807DD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798480352;
	b=qr8P0Ebb/BFQftKpE+lf8goX5vEwcyBH42dZwa+XkeiURozVmgtw5u05a1W+qh+o/m9X
	 i2P7HlLSzqFfjiSWfKe/vvXhyfCD9LtPskxI6HxvDNk1vkasfyEF/0WJbLc/xFZeu/8wI
	 CGC+m6lEd42a4Nh+B5hUR1zfudiWw0bqwaQVKC2uiTnVqoPA7AkB4VxoTi6bfJuaD9G5n
	 D5xk7ld9uKu1en1YnSws7EGlvMLCrTBl0HPY0f55rEwOWGsi5M2OU9b4GlNixwo5ZgFMM
	 T+ufDngJ0RNWJ4R+6vYCw5lhZuiVByELfQ/L7vs++n3hvGqMxPz3BwqyuqOOn8ehV+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798480352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=gs+fzYap6XMlwAaqytvYgIwItde49BTWBtmH5429D8A=;
	b=LOapBiGDIelcavd1kxka8PujPB9q0NNdQvF29r/ad+1CGcxYYMfZ4i1orlPnYlB/LIE5
	 lHFhty5JsVcpeMyn5QeptBZj2FQrv5BCEoujgoxhjJ4Sy7KX1AIy7xip/dBlxqDg04Ix5
	 kKJCcidyxD7mbLvOFDbbCsG4OAhfnGGbs9MORrOjXUY5eawIEBNN/EqeXEJQG2VXsVLEQ
	 EwDknaoA7kutcyb8+QjpcqUaH+fLRrtreIZ9YR6T76yJFWW4UxQQwphLTbZtUAA2K81Xy
	 RRgw72BQ42zHPhVa4yGXQWXO53cpx9sYit26BQFr5vwBi8bdhyYQUzLYZwCk5Whh4cA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798480352;
	bh=gs+fzYap6XMlwAaqytvYgIwItde49BTWBtmH5429D8A=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rbfEpxmqpdkpCsNidx1NsDcw5PzsIbCMT6T5HLZ65RDA5Ou+feb1ieSzjWgItp2/r
	 1ks91MO0HwYCQl5etNRF3tbxGvP/BpXfseBJFivfWo2VSm6PhZz/+UH1zeWvXZa7g+
	 MSTKUz0dkbRflcg7tuh9jmXlxsL0r01FiYnokWoRSF4Ul61OqgZed+T8VtN5v7lPqi
	 sCTWJAXGvtkC+h4CsMwbt09ugHw1D/lcpU/xxjMCWczltW863tGoOnHBjjoOsIaez1
	 6oeiBNRz+sDbL75FET+4mr8PUFr8o50A5Ej6AbOtLQNjkaMJ6a1Nx2xMjbJPOdI7rW
	 79/b2CjwU7Gqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B8C8807DD;
	Mon, 28 Dec 2026 17:52:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 95AF23D9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:52:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 876BD4040B
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:52:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2MpC_QVjespf for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 17:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DDDDB40401
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=william.sherrer1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Q0BK7iLC
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DDDDB40401
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:52:30 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f776e574d7so52325265ad.2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798480350; x=1799085150; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xLkbzvoj/076yjZvNFCx/hq9FgSucAg0zedn1ebquGU=;
 b=Q0BK7iLCDWnT6GtV60Tal5dCyesYvgLlUiUd9+0IQiGtwj2lANjip4zGPlu1DopKUU
 aMAA46MqmBzORMit7IN+kUUa1fX2B4fbmt9IwSTZ9ogCvyhbo0frHlLoaZ8ZB64oyMVA
 g6Uf1TYYx5ghZj8GwTcAha/lnfTfxpbKkrBqxOHFLqaN0xQ+vHQOE5jIeKLYsxjI8Nlm
 8qWZrr4/dTis5XSByl2qKp1XlViNWmMCB9GjitZsJyjG6hkSg/P0VizLHfU2IBSA39s7
 v6V7hvdJwuPjg6Cbxoz467UPn5nBRl+J8Vg3DaFTttxFwBAGCEEI6xUD9xnii4W314ul
 wTGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798480350; x=1799085150;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xLkbzvoj/076yjZvNFCx/hq9FgSucAg0zedn1ebquGU=;
 b=cxKZSs+FcmAXtvHnRHhqyGmCNsqHJxTWAB8J50B/mEajJHaedulgblDidOwbNac2qg
 l4/m9fuw8cCPmiNTKbLnbWqjXBoUUvXhi5EL8dThH1MK+9GT9LXOlM1PTQk9Rg4JX/RU
 TiL/UlqTuv4EluWoW/mf7GgtzXhlTT0pVyfRGnfPEhlbLP81BVworuOucR5sC1Di5Ze7
 NqszICFy4USzE7z1jHyrSEbePyIYLKPES+mhz49lOAB3ieBLPkx7GNIJBnufNfWoiB+i
 M2yuxFMn58SMv7UPrAOtJh/L9HrhyLHGkybrmP3m6okkBypvDpE7t0PMVK0LD5rZGqTT
 QwPg==
X-Gm-Message-State: AB4q+uEPSRbAJdCPfeuYsQZE4tZg8iXW1rDDMNTIbz7JA4tdjAJQs+9I
 q8++vNw6uP+srpbKe9MlHmYqcZnCLLGmIIU9syJl1j019Up/0wMuQ2C7LRPgXIOxKwIhSZ6J13T
 kPZUqJbb5xLLpAdKlW3ORtvuM+9jtL7k=
X-Gm-Gg: AZFdTZf0vwbp8OgR51mBW+wjOibaO5ta+Zw6i4ejmpvn0pEjjg2PQamJU+pNXOW6nhX
 BuHqLrBh+kVSCwMcDtJVMEVYrF8BO7SQydkgkIZUSitCkEfW6CG0w11t6wWq/GElcDAeE8QIhTS
 rI0+8kiJLNJtbLNfJnpOMIqHHXEMK4lT1ih5XJMMTqniGYS4MELnYjXEnrgdLe6CaWtChmVbKvk
 IEbC8bMk126lMQQmIHGbk4XOkCmbD4SnfHVi3TNKQQCmqcJ3Mf/0wp+eHBqtoA1cB4e7OoUFfVc
 j/A5uVHgRxlGH5wNkgB7OVwXJHglvduMxLND16PG8LOzPtFgyUKNQgMYaVO8weuyMk67jyoMlfc
 74BSoG2irvyzigSCJdZ0r3EsccvAw+ZHbNJWJq0V7EMCuRvj4Uf+WtobEqREgTvfUlnLcWYoNvM
 AWLHrcS7D6eZpEyDc=
X-Received: by 2002:a17:902:e5c4:b0:2f0:39c6:8ec8 with SMTP id
 d9443c01a7336-2f771d4aa5amr178388795ad.2.1798480349643; Mon, 28 Dec 2026
 09:52:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260312173714.1428063-2-william.sherrer1@gmail.com>
 <20261222225406.1491388-1-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261222225406.1491388-1-giulio.benetti@benettiengineering.com>
From: Will <william.sherrer1@gmail.com>
Date: Mon, 28 Dec 2026 12:52:18 -0500
X-Gm-Features: Aa3M54owsANAP9YTKBasWAHZNAVxJI9b1_WdAN-Lc-Nw98vzjpODnJJQ2cdrrMM
Message-ID: <CAAbgDwpHdRTPi7=FoGSZ1J6+rEVZ=PVoAdetBaJ4pO-mSENj9w@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 2/2] docs/manual/adding-packages-cargo.adoc:
 add instructions for offline vendoring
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKT24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgNTo1NOKAr1BNIEdpdWxpbyBCZW5l
dHRpCjxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKCj4gd2h5
IHJlbW92ZSB0aGlzPyBJdCBpcyBzdGlsbCB0cnVlOiBvbmNlIHRoZSB2ZW5kb3JlZCB0YXJiYWxs
IGlzIGluCj4gRExfRElSIChvciBvbiBhIG1pcnJvciksIHRoZSBidWlsZCBkb2Vzbid0IG5lZWQg
bmV0d29yayBhY2Nlc3MgYXQgYWxsLgoKWW91J3JlIGNvcnJlY3QgYW5kIEkgc2hvdWxkbid0IGhh
dmUgcmVtb3ZlZCBpdC4KCnYyIGRvZXMgbm90IG5lZWQgYSBjb25maWcgZmlsZSwgc28gdGhlcmUg
aXMgbm8gbmVlZCB0byBhZGQgYSBkb2N1bWVudApoZXJlIGFuZCBJIGhhdmUgZHJvcHBlZAp0aGlz
IHBhdGNoLiBUaGUgbmV3IG9wdGlvbiBoYXMgaXRzIG93biBoZWxwIHRleHQgbGlrZSBCUjJfR09Q
Uk9YWS4gSSdtCmhhcHB5IHRvIGFkZCBhIHNob3J0IG5vdGUKdG8gdGhlIG1hbnVhbCBpZiB5b3Ug
dGhpbmsgaXQncyB1c2VmdWwuCgpCZXN0IFJlZ2FyZHMsCldpbGxpYW0KX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApi
dWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1h
bi9saXN0aW5mby9idWlsZHJvb3QK
