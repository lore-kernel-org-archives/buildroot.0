Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B0606A329
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 10:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fucTGEgM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49029406AC;
	Mon, 14 Dec 2026 10:33:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DHeZ4aAyUBX1; Mon, 14 Dec 2026 10:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1105040682
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797244425;
	b=OAqHE/Hh9cYnS9hKDNaDM9ahjo/hACoxO9UK2hjrCg7c9rPhf5jiyjwN1jFTvgPJ7af/
	 cFzE+Pi57hnUrHGOFnaGMShGZXemOTA5vZgw3TzojWU5Npk7Bkj0An1djt966U1kaLQ82
	 cY7cm861MinzH4LsAPLF6s1fEwh88DwE+LEyDwgLGzlu1urykMNfk57I0lU/AhZyrMPDL
	 IjaKDA71oJBpETd0YdE31UyrHHT73VCgmeaDGW/9KwD4WmAdjngt6hjgSYEFBk2R62nSd
	 566FsTl63qmVRyVFXnF904L3wi8vIRBdNffCRffmaL0n199tSaQlOGoOYihEV1hZpxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797244425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mAC+QirHdXRjzRxlXcW0v4gMSxOb+9zgZ91OkJ6fX/I=;
	b=o2XKRPmwsJG4um7ByvyM9GwlFyLM9o+b91GuCWRloGxzIj5IChnuqVWqDtdGPI+LZF6f
	 ev9Exa4A4BNJnxzhL/4ZvSfa4wIy5TCSKL+EIf2tfroQ+8Mefn9ZDNvo3ly/9jxA0txn6
	 NcDsTw57VTOt9roDBCMNPIDegjW6rqzFj/ntnbH0zmS1TC3XfymSrIaJtWZYaSdvjhvJQ
	 WMQOOERu9rHqGSP9Ss70XhUk5jSEm5n3bj3bcSo+KTDxccA4bWSFTA7IeIteqNzA6pojr
	 g+RkqI0huDes3ACrUELxgvr2A1gN2aNPx2ut2VbwmVma4yoZFRxEBeK49h8YTaoVr+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797244425;
	bh=mAC+QirHdXRjzRxlXcW0v4gMSxOb+9zgZ91OkJ6fX/I=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=fucTGEgMdak4/+c6JvVj4kKmvE/3fmHDuVC5tEpG3yXOA+ZaAnU4gBMIPYWOEpQKW
	 R5Qksjmk30uPoGarwv+rqlRDkCuiYDlkc3x9jg+bgvni89zn3N7OIvbd0q+urK95Sx
	 4j8mCPek2raxRFaflw6ho3CwXYtW+uPAJE6A6Ip1cu4Lxtool4S1RMrCk5fVkeJQcC
	 SX9oyvCVXXlkIkF9G29bLdXrT/EwbhsuXMeeKIeDubEZ/Fk9Xq88/mol/1fSAzVR9r
	 Cwc1M3cG5s9dTCrINdoCmmS5oYrOapQnG/oewnx0CBpDOCjgZL6z+5G7Q3PAyIynYl
	 3ZAB+I/RpuDYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1105040682;
	Mon, 14 Dec 2026 10:33:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5962B4AB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:33:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3762940682
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:33:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PRlU4TCiuFHL for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 10:33:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 14F0D40608
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 14F0D40608
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:33:40 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so13412815e9.0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 02:33:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797244418; x=1797849218;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SxfEKh7XN8OpJb2kixgldzwSq3TRF62izULQC4vll8k=;
 b=itRRbYGDKQYxU/FWFcB9HyRIjWIITm+WlUr/ZzumX3lfP8rx2v5kOoaaj7Z52l6wtP
 XTscG1nQqHKrVBDKcgQf6nAMy9KyxcQ3z7mE40sagTz0HKkz1sOb93CBKnxqQcWiM41n
 xA8i4YLHY/uR6wUeXzPJXVz34sPQBV/TMr6rQbZ+a4bAD7LPbcwjEhuMM9pC38298lla
 WPwJXdkgZpNvtQI4s/cngaltAe+ZBxlIydNdAiHb6vqIC11X/OLKKzAkrySGAK4hs2DF
 o/qTxZg+p7mtZqPiJ46QZrUP+W+qHagViiOqbzET8YuahqY912NRVdAvC5OTNFutcZ9y
 5Olg==
X-Gm-Message-State: APuU4Z/astch//Zd1d4QJCm2J7qonOYnZLH5w3Tv0kSsC+HnHeoC/A5O
 8KgddEXj93pY294fA8yYPuot5fezlm3xo+avP3WZM0ucAsBpRdRoGQgr4e5I5hhoLseSo19wU/S
 OUoBrDiUhz6eE
X-Gm-Gg: AZFdTZcMqgDrph52vHZoBTAvkYjLi/I+S6+z2r09l+NFVcZQdKlpu/k2H3Eb/r5rv1n
 rT5rJHI4t3OhNcG5AcMlwg+gNdBgnyfi7RlvtBfWc1CXD39RcYhnyRNi6RdwgB97Y3etAW9X07p
 xeHWRL4IM8u7lgSQnXzGZWDEPiWiAh/yOhNEzVcMmpJ/MWedG7amT1ij6PZNK33thGVyzmOq3Un
 I8dxdReCzv+QXgEfvOATZMIepvVToQON5JpRMUr1gzHRr07RdTUB5QnR+ZJ+Js4OijmxUMAY10Z
 TQCPDT+pFW1LL3MJb3ivkCcIue7oOaP+PdkW/G6Wa8Hg8DmKdLKv14fbODqESSDHRZ1g5m7CtgM
 sK4YJfyyQLYHgDwTJB7urRPM+0ZclrZY+Wt9rII9UUc0RE9Bzxr8A8Faz0AFc49/OhZevKZ7uWJ
 enf7GnS9R3/DrrtcPTqxm3+q8OrsCjEhBqJJvDIwR66/9DpNn4atNmoAoJ/NbsCVchOQ0rreBOY
 vKc6thvcRBcGZbu4JCNbkTYxQfy8q/YFHAe9PckHkbfGP+kujWlx9NZDQkLfffwuQczEWfiTLH1
 TQnMHZPI2vq2J//zyV5VXg1Vr97NVig=
X-Received: by 2002:a05:600c:8012:b0:4bc:366c:3a34 with SMTP id
 5b1f17b1804b1-4bc3688a284mr94447895e9.14.1797244418510; 
 Mon, 14 Dec 2026 02:33:38 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ccf2sm9242780f8f.41.2026.12.14.02.33.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:33:36 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 11:33:23 +0100
Message-ID: <20261214103326.783941-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/python-django: security bump
 to version 5.2.20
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
Cc: Manuel Diener <manuel.diener@oss.othermo.de>,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Oli Vogt <oli.vogt.pub01@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, titouan.christophe@mind.be,
 thomas.perale@mind.be, Marcus Hoffmann <bubu@bubu1.eu>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rml4ZXMgdGhlIGZvbGxvd2luZyBzZWN1cml0eSBpc3N1ZXM6CgotIENWRS0yMDI2LTEyNDgyNzog
c2VydmVyLXNpZGUgZmlsZSB3cml0ZSB2aWEgUmFzdGVyRmllbGQgYXNzaWdubWVudC4KLSBDVkUt
MjAyNi0xMzIwOTI6IHBvdGVudGlhbCBTUUwgaW5qZWN0aW9uIGluIHJhbmdlIGFuZCBpbiBsb29r
dXBzLgotIENWRS0yMDI2LTExNTg2ODogcG90ZW50aWFsIFhTUyBpbiB0cnVuY2F0ZWNoYXJzX2h0
bWwuCi0gQ1ZFLTIwMjYtMTI1NjczOiBwb3RlbnRpYWwgY2FjaGUgcG9pc29uaW5nIHZpYSBkb3Qg
c2VnbWVudHMgaW4KICByZXF1ZXN0IHBhdGhzLgotIENWRS0yMDI2LTExOTY0MjogaW5mb3JtYXRp
b24gbGVha2FnZSBpbiBhZG1pbiBjaGFuZ2VsaXN0IHZpYSAicGsiCiAgYWxpYXMgZm9yIE9uZVRv
T25lRmllbGQuCi0gQ1ZFLTIwMjYtMTI3OTI5OiBpbmZvcm1hdGlvbiBsZWFrYWdlIGluIGFkbWlu
IGNoYW5nZWxpc3QgdmlhIHJldmVyc2UKICByZWxhdGlvbnMuCi0gQ1ZFLTIwMjYtMTMyODA5OiBo
ZWFwIGJ1ZmZlciBvdmVyZmxvdyBpbiBPR1JHZW9tZXRyeS53a2IuCgpodHRwczovL2RvY3MuZGph
bmdvcHJvamVjdC5jb20vZW4vNS4yL3JlbGVhc2VzLzUuMi4yMC8KaHR0cHM6Ly93d3cuZGphbmdv
cHJvamVjdC5jb20vd2VibG9nLzIwMjYvZGVjLzAyL3NlY3VyaXR5LXJlbGVhc2VzLwoKKGFsdGVy
bmF0aXZlIHRvIGNvbW1pdCA4Y2ExYTIzNzUzNzczMmEwOTI3NWZhNDNlMjQ3Yjk3ZjBiNGVkMzQz
KQpTaWduZWQtb2ZmLWJ5OiBSYXBoYcOrbCBNw6lsb3R0ZSA8cmFwaGFlbC5tZWxvdHRlQG1pbmQu
YmU+Ci0tLQogcGFja2FnZS9weXRob24tZGphbmdvL3B5dGhvbi1kamFuZ28uaGFzaCB8IDQgKyst
LQogcGFja2FnZS9weXRob24tZGphbmdvL3B5dGhvbi1kamFuZ28ubWsgICB8IDIgKy0KIDIgZmls
ZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L3BhY2thZ2UvcHl0aG9uLWRqYW5nby9weXRob24tZGphbmdvLmhhc2ggYi9wYWNrYWdlL3B5dGhv
bi1kamFuZ28vcHl0aG9uLWRqYW5nby5oYXNoCmluZGV4IDMwNjc2ZGRjNjAuLmMwY2Q1NTUxYmQg
MTAwNjQ0Ci0tLSBhL3BhY2thZ2UvcHl0aG9uLWRqYW5nby9weXRob24tZGphbmdvLmhhc2gKKysr
IGIvcGFja2FnZS9weXRob24tZGphbmdvL3B5dGhvbi1kamFuZ28uaGFzaApAQCAtMSw2ICsxLDYg
QEAKICMgbWQ1LCBzaGEyNTYgZnJvbSBodHRwczovL3B5cGkub3JnL3B5cGkvZGphbmdvL2pzb24K
LW1kNSAgNDhlODgzNTY2MDhmMDgwZmE0NjAyNTkyMDVlODg0ODcgIGRqYW5nby01LjIuMTkudGFy
Lmd6Ci1zaGEyNTYgIGFkMDNkOGFiYzUxZGJmZjk1ZWJmMzRiMjcxMjNjZjBjMjZhM2I2MmRiN2Jh
MGNkNTIwNzgzNjg2MzYyNTMzZDEgIGRqYW5nby01LjIuMTkudGFyLmd6CittZDUgIGU4NjZlZTVi
NWIzNGFhMjY2MTNhYTEwMjE1ODlhMmZlICBkamFuZ28tNS4yLjIwLnRhci5negorc2hhMjU2ICAz
N2EyODk1YjQwMzlhZDM4OGZmYzhmYjYyNjAzYWJhNDk3YjBjMmZlODg0ZWI0MGVhZDNlOGFkN2Ez
Y2NhZDU3ICBkamFuZ28tNS4yLjIwLnRhci5negogIyBMb2NhbGx5IGNvbXB1dGVkIHNoYTI1NiBj
aGVja3N1bXMKIHNoYTI1NiAgYjg0NjQxNWQxYjUxNGU5YzFkZmYxNGEyMmRlYjkwNmQ3OTRiYzU0
NmNhNjEyOWY5NTBhMThjZDA5MWUyYTY2OSAgTElDRU5TRQogc2hhMjU2ICBhNmZhNzIwNzRjMzE5
MjgxMjhhYWExODE2MjIwNDUwNzkzOGI3YTlhOGI4MTliZDgzM2ZhODI0Njc0NDE4MDBkICBkamFu
Z28vY29udHJpYi9naXMvbWVhc3VyZS5weQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9weXRob24tZGph
bmdvL3B5dGhvbi1kamFuZ28ubWsgYi9wYWNrYWdlL3B5dGhvbi1kamFuZ28vcHl0aG9uLWRqYW5n
by5tawppbmRleCBkMzZjNmI4MmNlLi5lYTY4ZmMxNDUzIDEwMDY0NAotLS0gYS9wYWNrYWdlL3B5
dGhvbi1kamFuZ28vcHl0aG9uLWRqYW5nby5taworKysgYi9wYWNrYWdlL3B5dGhvbi1kamFuZ28v
cHl0aG9uLWRqYW5nby5tawpAQCAtNCw3ICs0LDcgQEAKICMKICMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjCiAKLVBZVEhPTl9ESkFOR09fVkVSU0lPTiA9IDUuMi4xOQorUFlUSE9OX0RKQU5HT19WRVJT
SU9OID0gNS4yLjIwCiBQWVRIT05fREpBTkdPX1NPVVJDRSA9IGRqYW5nby0kKFBZVEhPTl9ESkFO
R09fVkVSU0lPTikudGFyLmd6CiAjIFRoZSBvZmZpY2lhbCBEamFuZ28gc2l0ZSBoYXMgYW4gdW5w
cmFjdGljYWwgVVJMCiBQWVRIT05fREpBTkdPX1NJVEUgPSBodHRwczovL2ZpbGVzLnB5dGhvbmhv
c3RlZC5vcmcvcGFja2FnZXMvc291cmNlL2QvZGphbmdvCi0tIAoyLjU0LjAKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxp
c3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21h
aWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
