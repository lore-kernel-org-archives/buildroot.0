Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F68606A699
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 11:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hwYCIqTo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C3EA405A4;
	Mon, 14 Dec 2026 11:25:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LxJHnA71AmSv; Mon, 14 Dec 2026 11:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1EED7405CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797247517;
	b=gQwOQ5rp9f1kgmBXaTOShwTBv/hljb/lRLxauL8XVZBYxdyTRRHWHeJJ79pXFFIzrLVh
	 XrvlJx7AudAJtkXX311rTrbwiQCYzQsKzbeGYZlxbviNp9DjJe21YkfIl4ubXg+aLxCht
	 F5p3pbHXipUUUjxcxbRNYGHTuvwYaPw0cb6PKe5ATR99wGyfv4z44Zr4jM4A3nJmynMCM
	 SFQQd8nCvAdvvAISQhzgOb1x6SVO5RJRnVcntnLUKyekWGEaAYngdx6Dch87h+Z6CVa6r
	 BqtNbbrzhdV8Uz1cxTUpwjO6z5EZg71maI85scqXHwNgL56PH3xU1T67BxoyXHWLgWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247517;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eyc/w/jpdMLatQ3AUEdXXblxUuFzYPA6GqZFYg/8zgA=;
	b=XcLRERTb3msADC709jfsa5AcXzyoeCeSFZ+mbpFO9f3V6w4FsmF0AcBndkQ6GTRaojfC
	 YJ4pfLLa/FrtLwaWoSdY7KF1YBgsgjtUSudZMMXbkHFmqFeFI6Vsn16WuTn/ejxK6J9fO
	 0+Ixz7QR+xPYEtTU05Pk4fqp6EVlaJqr6kzwvP88aAjLKzf6jhcfASDhg6jlQxkvtPIq3
	 77pgun2M0V6LGa4DljGKWo6XtrSjWJCoaq1IUr2D7cZ3YvTSUTga+dMh2RrOmoD3d82pb
	 TU+xU3gp2eVUMXKpda4TT9rDzsBztTZvGJa8dnxJh9TReTN4/LU56KdqotExQrk/hEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797247517;
	bh=eyc/w/jpdMLatQ3AUEdXXblxUuFzYPA6GqZFYg/8zgA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hwYCIqToYxElXnsAvcuFONf5WUWmRBmdCM1yAln7cL/qhsrHXaResQYTpFEdwwdfk
	 REd+KiO83OSEoms2SwxYwwGWzyziqRu6TR4D59PbIc+kmDQ/RuImISeqtNMh6CvZrI
	 ZkCEMq5SGOktNow1bSnQD6fnc7f73lyuLaZLLYbUvVG9bggq9Y1NhGeKmQMGVxm3L+
	 fvCYBHxFFTdy4bakzPG/8v+nnA/C2x0L60R6IfH+20haC/UFWWNqiO9jt/vsXf9LNl
	 PyFnO5LIkxeHo2lVaeX/XF5vbNUy3X7ZBv4i5osqwZwHVLc3T+g5eiJR4Umewn4X6M
	 s3RDiejmyX1Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1EED7405CF;
	Mon, 14 Dec 2026 11:25:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 48A25762
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B312606DB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TnIb0mog114b for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 11:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 009EC606E0
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 009EC606E0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:25:12 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso3314515e9.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 03:25:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247511; x=1797852311;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2dgIywrYbz4S/YVdDVv2NoHuPAZAjlVmS6ITnfPyx2U=;
 b=DY2Rm/V5lkoMPcRqiH8rW4yVxnP2DGaBfvG3FPpAJ9Br7BNF16cQGSnoQ4pihZ6xxi
 5pIbxp1P8L/1yzyGTChTsc32+P3MzdPIY1BjgAkKpT6hOBhBBLQRUzdh/bmQGGLJhl2R
 x9c6gvQhZWmLf2SX9LeO6gHq/v/eMy8jQ04rnqMVuW+bq80P/IvQtSAqgZSO1WWXLOZC
 yuwFuMOY4RrIAxksCTJLfxEFslXSTWZHxISpf6Tw8LNlJ8Pd9O2PRBDH6DV0rIcbF4uj
 5IfJABSObtm3/ljPqJx9JsrUErie+B50U0jP0AHOR1ichsmIi9ODoYbAD5/ZNHMzVG5J
 1MZQ==
X-Gm-Message-State: APuU4Z+jfQaol+d6lQfBN0tq2YKv57MVSRWeJNL8wkZoBA81E1uI8fRw
 a9+LRVz4ECocO3MO6fkuc7XKxp/fRaMxIVaDHqxbGF1Ze2nJknq5I8OnDX7Gj2JwJm5JxPlqgg7
 /HHEeLVf9pzo7
X-Gm-Gg: AZFdTZcUsshhhFRu/lON8+lRLLTm1FJsvtlwtd1LTC0FcKvwh2wo0Q6OcoAlEx9Zxc1
 lDEvJDOgIepW+iUtR+FqA/D5asI9tohB/+gyfRl6unlcxcPK/RsnmHE55KJFHYXDq1X66vjtf6L
 n2TO6c+1j1Wh+v6IFzE6dqzrUWFx4mz+wDiMqhAUDyDrU4kRr7nNi1aSvRj/m1oefCOK3pPtUZa
 60JV2b9UT/ojOwkBW/jXFsT4fs73ViRnuUphaQon6e/hLCEDw/LbxC00iA2GBG9q56bUcZTn+AT
 U3ovwj4mgZaFlJ3L7GDM/r3yTVTqUZR1u8fJn2iwBVu2rA8qN6FwOKnuM+Czk1gQNkOOs/SH8jz
 xcD7J+AUteTUpZlw7ZNUz2xGClfcKZSaJfdBjuf98OeX03hCctSNE0oGEO4Y7QL81Z0RRqUUFmS
 zEEwAi07s9OzezN0KKWDEKG56IcotZRpGStb6jKyj+U68bzEre9g/Xk2KtCjWHGYBvKWXyiBlrI
 LMVtUc11mw0ElJHCzQjbBOBZXpUdUgOkoG5l//6Gy2SZE6lfmTKQZhStlVgEzSKK0jaMoPzG79P
 T/NH99fvr1ZQInJHu+JVJBJjGKlMdb0=
X-Received: by 2002:a05:600c:3490:b0:4bc:9068:fc43 with SMTP id
 5b1f17b1804b1-4bc9068fce8mr70176825e9.20.1797247510730; 
 Mon, 14 Dec 2026 03:25:10 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a496beesm263798125e9.9.2026.12.14.03.25.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:25:10 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Olivier Schonken <olivier.schonken@gmail.com>
Date: Mon, 14 Dec 2026 12:25:01 +0100
Message-ID: <20261214112504.886119-2-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214112504.886119-1-raphael.melotte@mind.be>
References: <20261214112504.886119-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 2/2] package/qpdf: add upstream
 security fix for CVE-2026-147285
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LSBDVkUtMjAyNi0xNDcyODU6CiAgICBxcGRmIGJlZm9yZSAxMi40LjMgY29udGFpbnMgYSBkZW5p
YWwgb2Ygc2VydmljZSB2dWxuZXJhYmlsaXR5IGluCiAgICBRUERGX2xpbmVhcml6YXRpb24uY2Mg
dGhhdCBhbGxvd3MgYXR0YWNrZXJzIHRvIHRyaWdnZXIgaHVnZSBtZW1vcnkKICAgIGFsbG9jYXRp
b25zIHZpYSB1bmJvdW5kZWQgc2hhcmVkIG9iamVjdCBjb3VudHMgaW4gaGludCB0YWJsZXMuCiAg
ICBBdHRhY2tlcnMgY2FuIHN1cHBseSBhIHNtYWxsIGNyYWZ0ZWQgbGluZWFyaXplZCBQREYgd2l0
aCBsYXJnZQogICAgbnNoYXJlZF90b3RhbCBvciBuc2hhcmVkX29iamVjdHMgdmFsdWVzIGFuZCB6
ZXJvIGJpdCB3aWR0aHMsCiAgICBjYXVzaW5nIG11bHRpLUdpQiBhbGxvY2F0aW9ucyB0aGF0IGNy
YXNoIHFwZGYgLS1jaGVjayBvcgogICAgY2hlY2tMaW5lYXJpemF0aW9uKCkuCgpGb3IgbW9yZSBp
bmZvcm1hdGlvbiwgc2VlOgogIC0gaHR0cHM6Ly93d3cuY3ZlLm9yZy9DVkVSZWNvcmQ/aWQ9Q1ZF
LTIwMjYtMTQ3Mjg1CiAgLSBodHRwczovL2dpdGh1Yi5jb20vcXBkZi9xcGRmL3NlY3VyaXR5L2Fk
dmlzb3JpZXMvR0hTQS0yNDhyLXhxYzMtOTUzOAoKVGhlIHVwc3RyZWFtIGZpeCBkb2VzIG5vdCBh
cHBseSBvbiAxMC41LjAuIFRoZSBwYXRjaCBpcyBhIGJhY2twb3J0CnRoYXQgdXNlcyB0aGUgMTAu
NS4wIGVxdWl2YWxlbnRzIG9mIHRoZSBDKysyMCBjb21wYXJpc29uIGFuZCBvZiB0aGUKZXJyb3Ig
aGVscGVycy4KCihhbHRlcm5hdGl2ZSB0byBjb21taXQgZjhhYWIyZDkzOTBiNWZkZmQyMmNhNWM5
MGU5ZTlmZGVlMWFkYTk3YSkKQXNzaXN0ZWQtYnk6IExMTQpTaWduZWQtb2ZmLWJ5OiBSYXBoYcOr
bCBNw6lsb3R0ZSA8cmFwaGFlbC5tZWxvdHRlQG1pbmQuYmU+Ci0tLQogLi4ucml6YXRpb24taGlu
dC1jb3VudHMtYnktb2JqZWN0LWNvdW50LnBhdGNoIHwgODUgKysrKysrKysrKysrKysrKysrKwog
cGFja2FnZS9xcGRmL3FwZGYubWsgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDMgKwogMiBm
aWxlcyBjaGFuZ2VkLCA4OCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGFja2Fn
ZS9xcGRmLzAwMDItQm91bmQtbGluZWFyaXphdGlvbi1oaW50LWNvdW50cy1ieS1vYmplY3QtY291
bnQucGF0Y2gKCmRpZmYgLS1naXQgYS9wYWNrYWdlL3FwZGYvMDAwMi1Cb3VuZC1saW5lYXJpemF0
aW9uLWhpbnQtY291bnRzLWJ5LW9iamVjdC1jb3VudC5wYXRjaCBiL3BhY2thZ2UvcXBkZi8wMDAy
LUJvdW5kLWxpbmVhcml6YXRpb24taGludC1jb3VudHMtYnktb2JqZWN0LWNvdW50LnBhdGNoCm5l
dyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLmQ4ZjNiODVmOGMKLS0tIC9kZXYv
bnVsbAorKysgYi9wYWNrYWdlL3FwZGYvMDAwMi1Cb3VuZC1saW5lYXJpemF0aW9uLWhpbnQtY291
bnRzLWJ5LW9iamVjdC1jb3VudC5wYXRjaApAQCAtMCwwICsxLDg1IEBACitGcm9tIDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAx
CitGcm9tOiBKYXkgQmVya2VuYmlsdCA8ZWpiQHFsLm9yZz4KK0RhdGU6IFRodSwgMjYgTm92IDIw
MjYgMTY6NTE6MDIgLTA1MDAKK1N1YmplY3Q6IFtQQVRDSF0gQm91bmQgbGluZWFyaXphdGlvbiBo
aW50IGNvdW50cyBieSBvYmplY3QgY291bnQgKGZpeGVzCisgIzE3MzkpCisKK0EgemVyby1iaXQg
ZmllbGQgaW4gYSBoaW50IHRhYmxlIGNvbnN1bWVzIG5vdGhpbmcgZnJvbSB0aGUgYml0CitzdHJl
YW0sIHNvIHJ1bm5pbmcgb3V0IG9mIGJpdHMgZG9lc24ndCBzdG9wIGEgYm9ndXMgY291bnQuIFdp
dGggc3VjaAorZmllbGRzLCBhIGh1Z2UgbnNoYXJlZF90b3RhbCBpbiB0aGUgc2hhcmVkIG9iamVj
dCBoaW50IHRhYmxlLCBvciBhCitodWdlIHBlci1wYWdlIHNoYXJlZCBvYmplY3QgY291bnQgaW4g
dGhlIHBhZ2Ugb2Zmc2V0IGhpbnQgdGFibGUsCittYWRlIC0tY2hlY2ssIC0tY2hlY2stbGluZWFy
aXphdGlvbiwgYW5kIC0tc2hvdy1saW5lYXJpemF0aW9uCitleGhhdXN0IG1lbW9yeS4gUmVqZWN0
IGVpdGhlciBjb3VudCBpZiBpdCBleGNlZWRzIHRoZSBudW1iZXIgb2YKK29iamVjdHMgaW4gdGhl
IGZpbGUuIEVhY2ggc2hhcmVkIG9iamVjdCBncm91cCBjb250YWlucyBhdCBsZWFzdCBvbmUKK29i
amVjdCwgYW5kIHRoZSBncm91cHMgYXJlIGRpc2pvaW50LgorCitBZGQgdGVzdCBmaWxlcyBmb3Ig
Ym90aCBjYXNlcyBhbmQgZm9yIGEgcGxhdXNpYmxlIGNvdW50IHRoYXQgcnVucworcGFzdCB0aGUg
ZW5kIG9mIHRoZSBiaXQgc3RyZWFtLCB3aGljaCB0aGUgbmV3IGNoZWNrIGRvZXNuJ3QgY2F0Y2gu
CitsaW5lYXJpemF0aW9uLWxhcmdlLXZlY3Rvci1hbGxvYy5wZGYgaGFzIGEgZ2FyYmFnZSBuc2hh
cmVkX3RvdGFsLCBzbworaXQgbm93IGZhaWxzIHRoZSBuZXcgY2hlY2sgaW5zdGVhZCBvZiBvdmVy
Zmxvd2luZyB0aGUgYml0IHN0cmVhbS4KKworQ28tQXV0aG9yZWQtQnk6IENsYXVkZSBPcHVzIDUu
NSA8bm9yZXBseUBhbnRocm9waWMuY29tPgorCitbQmFja3BvcnQ6IHVzZSBDKysxNCBjb21wYXJp
c29ucyBpbnN0ZWFkIG9mIHN0ZDo6Y21wX2dyZWF0ZXIsCitRUERGRXhjIGluc3RlYWQgb2YgZGFt
YWdlZFBERigpIGFuZCBRVXRpbDo6dWludF90b19zdHJpbmcoKQoraW5zdGVhZCBvZiBzdGQ6OnRv
X3N0cmluZygpOyBkcm9wIHRoZSB0ZXN0IGFuZCByZWxlYXNlIG5vdGVzIGNoYW5nZXMuXQorCitV
cHN0cmVhbTogaHR0cHM6Ly9naXRodWIuY29tL3FwZGYvcXBkZi9jb21taXQvMTg5NGJkNWEzZTEy
YWFmZTE2MjRkOTJiNWVmZjlhZDFjYTYwMjRlZQorQ1ZFOiBDVkUtMjAyNi0xNDcyODUKK1NpZ25l
ZC1vZmYtYnk6IFJhcGhhw6tsIE3DqWxvdHRlIDxyYXBoYWVsLm1lbG90dGVAbWluZC5iZT4KKy0t
LQorIGxpYnFwZGYvUVBERl9saW5lYXJpemF0aW9uLmNjIHwgMzEgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKworIDEgZmlsZSBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspCisKK2RpZmYg
LS1naXQgYS9saWJxcGRmL1FQREZfbGluZWFyaXphdGlvbi5jYyBiL2xpYnFwZGYvUVBERl9saW5l
YXJpemF0aW9uLmNjCitpbmRleCAxZjU5YjYwMC4uZjhlMjE1NGQgMTAwNjQ0CistLS0gYS9saWJx
cGRmL1FQREZfbGluZWFyaXphdGlvbi5jYworKysrIGIvbGlicXBkZi9RUERGX2xpbmVhcml6YXRp
b24uY2MKK0BAIC00MzQsNiArNDM0LDI0IEBAIFFQREY6OnJlYWRIUGFnZU9mZnNldChCaXRTdHJl
YW0gaCkKKyAgICAgbG9hZF92ZWN0b3JfaW50KGgsIG5pdGVtcywgZW50cmllcywKKyAJCSAgICB0
Lm5iaXRzX25zaGFyZWRfb2JqZWN0cywKKyAJCSAgICAmSFBhZ2VPZmZzZXRFbnRyeTo6bnNoYXJl
ZF9vYmplY3RzKTsKKysgICAgLy8gQSB6ZXJvLWJpdCBmaWVsZCBjb25zdW1lcyBub3RoaW5nIGZy
b20gdGhlIGJpdCBzdHJlYW0sIHNvIHRoZQorKyAgICAvLyBzdHJlYW0ncyBzaXplIGRvZXNuJ3Qg
bGltaXQgdGhlc2UgY291bnRzLiBFYWNoIHNoYXJlZAorKyAgICAvLyBpZGVudGlmaWVyIG5hbWVz
IGEgc2hhcmVkIG9iamVjdCBncm91cCwgYW5kIHRoZSBncm91cHMgYXJlCisrICAgIC8vIGRpc2pv
aW50IHNldHMgb2Ygb2JqZWN0cy4KKysgICAgc2l6ZV90IG5vYmplY3RzID0gdGhpcy0+bS0+eHJl
Zl90YWJsZS5zaXplKCk7CisrICAgIGZvciAoc2l6ZV90IGkgPSAwOyBpIDwgZW50cmllcy5zaXpl
KCk7ICsraSkKKysgICAgeworKyAgICAgICAgaWYgKChlbnRyaWVzLmF0KGkpLm5zaGFyZWRfb2Jq
ZWN0cyA+IDApICYmCisrICAgICAgICAgICAgKHRvUyhlbnRyaWVzLmF0KGkpLm5zaGFyZWRfb2Jq
ZWN0cykgPiBub2JqZWN0cykpCisrICAgICAgICB7CisrICAgICAgICAgICAgdGhyb3cgUVBERkV4
YyhxcGRmX2VfZGFtYWdlZF9wZGYsIHRoaXMtPm0tPmZpbGUtPmdldE5hbWUoKSwKKysgICAgICAg
ICAgICAgICAgICAgICAgICAgICJsaW5lYXJpemF0aW9uIGhpbnQgdGFibGUiLAorKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgdGhpcy0+bS0+ZmlsZS0+Z2V0TGFzdE9mZnNldCgpLAorKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgInBhZ2UgIiArIFFVdGlsOjp1aW50X3RvX3N0cmluZyhpKSAr
CisrICAgICAgICAgICAgICAgICAgICAgICAgICAiOiBudW1iZXIgb2Ygc2hhcmVkIG9iamVjdHMg
ZXhjZWVkcyIKKysgICAgICAgICAgICAgICAgICAgICAgICAgICIgbnVtYmVyIG9mIG9iamVjdHMg
aW4gZmlsZSIpOworKyAgICAgICAgfQorKyAgICB9CisgICAgIGxvYWRfdmVjdG9yX3ZlY3Rvciho
LCBuaXRlbXMsIGVudHJpZXMsCisgCQkgICAgICAgJkhQYWdlT2Zmc2V0RW50cnk6Om5zaGFyZWRf
b2JqZWN0cywKKyAJCSAgICAgICB0Lm5iaXRzX3NoYXJlZF9pZGVudGlmaWVyLAorQEAgLTQ2Niw2
ICs0ODQsMTkgQEAgUVBERjo6cmVhZEhTaGFyZWRPYmplY3QoQml0U3RyZWFtIGgpCisgICAgIFFU
Qzo6VEMoInFwZGYiLCAiUVBERiBsaW4gbnNoYXJlZF90b3RhbCA+IG5zaGFyZWRfZmlyc3RfcGFn
ZSIsCisgCSAgICAodC5uc2hhcmVkX3RvdGFsID4gdC5uc2hhcmVkX2ZpcnN0X3BhZ2UpID8gMSA6
IDApOworIAorKyAgICAvLyBBIHplcm8tYml0IGZpZWxkIGNvbnN1bWVzIG5vdGhpbmcgZnJvbSB0
aGUgYml0IHN0cmVhbSwgc28gdGhlCisrICAgIC8vIHN0cmVhbSdzIHNpemUgZG9lc24ndCBsaW1p
dCBuc2hhcmVkX3RvdGFsLiBFYWNoIGdyb3VwIGNvbnRhaW5zCisrICAgIC8vIGF0IGxlYXN0IG9u
ZSBvYmplY3QsIGFuZCB0aGUgZ3JvdXBzIGFyZSBkaXNqb2ludC4KKysgICAgaWYgKCh0Lm5zaGFy
ZWRfdG90YWwgPiAwKSAmJgorKyAgICAgICAgKHRvUyh0Lm5zaGFyZWRfdG90YWwpID4gdGhpcy0+
bS0+eHJlZl90YWJsZS5zaXplKCkpKQorKyAgICB7CisrICAgICAgICB0aHJvdyBRUERGRXhjKHFw
ZGZfZV9kYW1hZ2VkX3BkZiwgdGhpcy0+bS0+ZmlsZS0+Z2V0TmFtZSgpLAorKyAgICAgICAgICAg
ICAgICAgICAgICAibGluZWFyaXphdGlvbiBoaW50IHRhYmxlIiwKKysgICAgICAgICAgICAgICAg
ICAgICAgdGhpcy0+bS0+ZmlsZS0+Z2V0TGFzdE9mZnNldCgpLAorKyAgICAgICAgICAgICAgICAg
ICAgICAibnVtYmVyIG9mIHNoYXJlZCBvYmplY3QgZ3JvdXBzIGV4Y2VlZHMiCisrICAgICAgICAg
ICAgICAgICAgICAgICIgbnVtYmVyIG9mIG9iamVjdHMgaW4gZmlsZSIpOworKyAgICB9CisrCisg
ICAgIHN0ZDo6dmVjdG9yPEhTaGFyZWRPYmplY3RFbnRyeT4mIGVudHJpZXMgPSB0LmVudHJpZXM7
CisgICAgIGVudHJpZXMuY2xlYXIoKTsKKyAgICAgaW50IG5pdGVtcyA9IHQubnNoYXJlZF90b3Rh
bDsKKy0tIAorMi41NC4wCisKZGlmZiAtLWdpdCBhL3BhY2thZ2UvcXBkZi9xcGRmLm1rIGIvcGFj
a2FnZS9xcGRmL3FwZGYubWsKaW5kZXggZDQ3OTUxNTc4OS4uMTdmYTRhNjI3NCAxMDA2NDQKLS0t
IGEvcGFja2FnZS9xcGRmL3FwZGYubWsKKysrIGIvcGFja2FnZS9xcGRmL3FwZGYubWsKQEAgLTEy
LDYgKzEyLDkgQEAgUVBERl9MSUNFTlNFX0ZJTEVTID0gTElDRU5TRS50eHQgQXJ0aXN0aWMtMi4w
CiBRUERGX0NQRV9JRF9WQUxJRCA9IFlFUwogUVBERl9ERVBFTkRFTkNJRVMgPSBob3N0LXBrZ2Nv
bmYgemxpYiBqcGVnCiAKKyMgMDAwMi1Cb3VuZC1saW5lYXJpemF0aW9uLWhpbnQtY291bnRzLWJ5
LW9iamVjdC1jb3VudC5wYXRjaAorUVBERl9JR05PUkVfQ1ZFUyArPSBDVkUtMjAyNi0xNDcyODUK
KwogUVBERl9DT05GX09QVFMgPSAtLXdpdGgtcmFuZG9tPS9kZXYvdXJhbmRvbQogCiBpZmVxICgk
KEJSMl9VU0VfV0NIQVIpLCkKLS0gCjIuNTQuMAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
